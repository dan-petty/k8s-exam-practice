#!/usr/bin/env python3
"""Write labs/catalog.json, the one file that a program needs to find and show the labs.

The source is the lab.yaml of each lab. The script adds what it can read from the other files of the
folder: the Kubernetes objects of the start state and the results that the check looks for. With
--check it writes nothing, tells what is wrong with a lab and exits 1 when the catalog is out of date.
"""

import json
import re
import sys
from pathlib import Path

import yaml

ROOT = Path(__file__).resolve().parent.parent
LABS = ROOT / "labs"
EXAMS = {"cka": "administrators", "cks": "security specialists", "ckad": "application developers"}
KEYS = {
    "id": str, "title": str, "exam": str, "topic": str, "goal": str, "points": int, "minutes": int,
    "clusters": list, "addons": list, "ready": list, "uses_labs": list,
}  # fmt: skip
# The keys that a lab about one request can add, for a program that shows where the request stops.
REQUEST = {"from", "url", "answer"}
FAULT = {"change", "error", "hint"}


def traffic_problems(lab: dict) -> list[str]:
    """What is wrong with the optional keys `request` and `faults` of a lab."""
    found = []
    request, faults = lab.get("request"), lab.get("faults", [])
    if "request" in lab and (not isinstance(request, dict) or request.keys() != REQUEST):
        found.append(f"request must have the keys {', '.join(sorted(REQUEST))}")
    if "faults" in lab and "request" not in lab:
        found.append("faults needs a request")
    if not isinstance(faults, list) or any(not isinstance(f, dict) or f.keys() != FAULT for f in faults):
        found.append(f"each of faults must have the keys {', '.join(sorted(FAULT))}")
    return found


def objects(folder: Path) -> list[dict]:
    """The Kubernetes objects of the manifests of a lab."""
    found = []
    for path in sorted((folder / "manifests").glob("*.yaml")):
        for doc in yaml.safe_load_all(path.read_text()):
            meta = doc["metadata"]
            found.append({"kind": doc["kind"], "name": meta["name"], "namespace": meta.get("namespace"),
                          "file": path.relative_to(ROOT).as_posix()})  # fmt: skip
    return found


def read_lab(folder: Path, problems: list[str]) -> dict:
    """One entry of the catalog. Each problem goes into `problems`."""
    where = folder.relative_to(ROOT).as_posix()
    lab = yaml.safe_load((folder / "lab.yaml").read_text())
    for key, kind in KEYS.items():
        if not isinstance(lab.get(key), kind):
            problems.append(f"{where}/lab.yaml: {key} must be a {kind.__name__}")
    problems += [f"{where}/lab.yaml: {problem}" for problem in traffic_problems(lab)]
    for key in lab.keys() - KEYS.keys() - {"request", "faults"}:
        problems.append(f"{where}/lab.yaml: unknown key {key}")
    number = folder.name[:2]
    if (lab["id"], lab["exam"]) != (f"{folder.parent.name}-{number}", folder.parent.name):
        problems.append(f"{where}/lab.yaml: id and exam must match the folder")
    if (folder / "task.md").read_text().splitlines()[0] != f"# {lab['title']}":
        problems.append(f"{where}/task.md: the heading must be the title of lab.yaml")
    if "\n```bash\n" not in (folder / "answer.md").read_text():
        problems.append(f"{where}/answer.md: there is no bash block to run")
    for addon in lab["addons"]:
        if not list((folder.parent / "addons").glob(f"{addon}.*")):
            problems.append(f"{where}/lab.yaml: there is no add-on {addon}")
    checks = re.findall(r'^(?:ok|guard) "([^"]+)"', (folder / "check.sh").read_text(), re.M)
    if not checks:
        problems.append(f"{where}/check.sh: there is no check")
    return {
        **lab,
        "number": int(number),
        "folder": where,
        "objects": objects(folder),
        "checks": checks,
    }


def main() -> int:
    problems: list[str] = []
    exams = []
    for exam, audience in EXAMS.items():
        labs = [read_lab(path.parent, problems) for path in sorted((LABS / exam).glob("[0-9]*/lab.yaml"))]
        if [lab["number"] for lab in labs] != list(range(1, len(labs) + 1)):
            problems.append(f"labs/{exam}: the numbers of the labs must be 1, 2, 3 and so on")
        if (total := sum(lab["points"] for lab in labs)) != 100:
            problems.append(f"labs/{exam}: the points add up to {total}, not 100")
        exams.append({"exam": exam, "audience": audience, "labs": labs})
    if problems:
        print("\n".join(problems), file=sys.stderr)
        return 1

    text = json.dumps({"exams": exams}, indent=2, ensure_ascii=False) + "\n"
    target = LABS / "catalog.json"
    if "--check" in sys.argv[1:]:
        if not target.exists() or target.read_text() != text:
            print("labs/catalog.json is out of date. Run: tools/build-catalog.py", file=sys.stderr)
            return 1
        return 0
    target.write_text(text)
    return 0


if __name__ == "__main__":
    sys.exit(main())
