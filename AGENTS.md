# k8s-exam-practice — AI Agent Instructions

k8s-exam-practice holds practice labs for Kubernetes and the Ansible role that runs them in a disposable virtual machine. Its readers are people who study, so a lab must be right before it is clever.

This file is the single source of truth for AI agent instructions. [CLAUDE.md](./CLAUDE.md), [GEMINI.md](./GEMINI.md) and [.github/copilot-instructions.md](./.github/copilot-instructions.md) are thin pointers to this file.

## Rules for every task

1. Branch from `main` and open a pull request for every change.
2. Write the test before the code.
3. Before you push, run the command of each CI job whose files your change touches (README.md, "Checks").
4. Keep every task original. Never add a real exam question, or a text that someone remembers from an exam.
5. Call the project unofficial. Never call it certified, endorsed or a predictor of a result.
6. Run a changed lab for real with `tests/run-answers.sh <exam> <number>`: untouched it scores 0, and its answer scores in full.
7. Run `tools/build-catalog.py` after a change to a lab. Never edit `labs/catalog.json` by hand.
8. Keep each lab able to run alone, and keep every command on the kubeconfig in `~/exam-lab`.
9. Never let the virtual machine reach the host or a private network (`ansible/roles/lab_vm/`).
10. Keep secrets and private data out of the repository. Use `example.com` and the RFC 5737 addresses.
11. Write the pull request title and each commit subject that lands on `main` as a Conventional Commit. release-please reads their types for the next release version (README.md, "Releases").

## Where to look

| When you | Read |
| --- | --- |
| Start a task or look up a rule | [README.md](./README.md) |
| Add or change a lab | [labs/README.md](./labs/README.md) |
| Change the virtual machine | [ansible/roles/lab_vm/README.md](./ansible/roles/lab_vm/README.md) |
| Propose a larger change | [openspec/](./openspec/) |
