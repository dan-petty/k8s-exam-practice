# k8s-exam-practice

Hands-on Kubernetes practice for people who are preparing for the CKA, CKS or CKAD exam, or who want
to see how a cluster behaves when something in it is wrong. There are 56 labs in three timed sets.
Each lab builds a real cluster in a known state, gives you a task, scores the result and shows one
way to solve it. The clusters are disposable and stay apart from every other cluster that you use.

> **This is an unofficial study project.** Its tasks are original, written from the published topic lists;
> they are not real exam questions. The project isn't affiliated with or endorsed by the Cloud Native
> Computing Foundation or The Linux Foundation, and a score here doesn't predict a result there.

## Start a lab

You need Docker, [kind](https://kind.sigs.k8s.io/), kubectl, Helm, OpenSSL and bash 5 ("What you
need"). Then build one lab, read its task, work on it and check it:

```sh
git clone https://github.com/dan-petty/k8s-exam-practice.git
cd k8s-exam-practice
./lab up cka 14
./lab task cka 14
export KUBECONFIG=~/exam-lab/kubeconfig   # in the terminal that you practice in
./lab check cka 14
./lab answer cka 14
./lab down cka
```

Leave the number out to build a whole set, and set a timer for 120 minutes.

| Command | What it does |
| --- | --- |
| `./lab list [EXAM]` | Lists the labs, with their points and minutes. |
| `./lab up EXAM [N...]` | Builds the clusters and plants the start state of the whole set, or of the labs that you name. |
| `./lab task EXAM [N...]` | Prints the tasks. |
| `./lab check EXAM [N...]` | Scores your work. Run it as often as you like. |
| `./lab answer EXAM N...` | Prints one way to solve a lab, with the reason for it. |
| `./lab down EXAM` | Deletes the clusters and the files of the set. |

## What is in here

| Set | Labs | Topics |
| --- | --- | --- |
| [`cka`](labs/cka/) | 17 | Cluster architecture, workloads, services and networking, storage, troubleshooting |
| [`cks`](labs/cks/) | 20 | Cluster setup and hardening, system hardening, workload security, supply chain, runtime security |
| [`ckad`](labs/ckad/) | 19 | Application design, deployment, observability, configuration and security, services and networking |

Each set has 100 points. An untouched lab scores 0: a check that only confirms that you broke nothing
counts once you have solved a part of the task.

## Where the labs run

| Place | How | When it fits |
| --- | --- | --- |
| Your computer | `./lab`, as above | You have Docker and enough free memory. |
| A Linux server | A disposable virtual machine from the Ansible role [`lab_vm`](ansible/roles/lab_vm/README.md) | A homelab that also runs a cluster you care about. |

Both use the same labs and the same commands. The difference is what a lab can touch.

On your computer, `./lab` writes only to `~/exam-lab` and uses its own kubeconfig, so no command of a
lab can reach another cluster by mistake. The nodes of kind are privileged containers, and they share
the kernel of your computer.

A server that runs a real cluster needs more distance. Some labs stop a kubelet, break an API server
or load a security policy, and Docker changes the firewall rules of its host. So the role puts Docker
and kind in a virtual machine with a kernel of its own, a fixed limit on memory and CPU, and no route
to the server or to a private network. It doesn't start again by itself after a reboot, and one
command removes it. A private k3s homelab uses the role in this way.

```yaml
# collections/requirements.yml of the consumer
collections:
  - name: https://github.com/dan-petty/k8s-exam-practice.git#/ansible/
    type: git
    version: vX.Y.Z
```

```sh
ansible-playbook dan_petty.k8s_exam_practice.lab_vm -e target_hosts=<host>
ssh -t <host> sudo exam-lab                                                 # a shell with the labs
ansible-playbook dan_petty.k8s_exam_practice.lab_vm -e target_hosts=<host> -e lab_vm_state=absent
```

## What you need

- Docker, with about 8 GiB of free memory for a whole set and 2 to 4 GiB for one lab. The set `cka`
  is the largest: three clusters with six nodes.
- kind, kubectl and Helm. `tools/install-tools.sh ~/.local/bin` installs the versions that the labs
  are tested with on Linux, and checks each download against its published checksum.
- OpenSSL and bash 5. On a Mac: `brew install bash`.
- On Linux, more file watchers than the default. `./lab up` tells you the command when it needs them.

The clusters run the Kubernetes version that `labs/<exam>/exam.sh` names. The first start downloads
the images, so it takes longer than the next ones.

## Layout

| Folder | Content |
| --- | --- |
| `lab`, `lib/` | The command, and the parts of it that build a cluster and score a lab. |
| `labs/<exam>/<number>-<name>/` | One lab: its description, task, answer, check and start state ([labs/README.md](labs/README.md)). |
| `labs/catalog.json` | Every lab in one file that a program can read. |
| `ansible/` | The Ansible collection `dan_petty.k8s_exam_practice` with the role `lab_vm`. |
| `tools/` | The installer of the tools and the generator of the catalog. |
| `tests/` | The tests of the labs and of the collection. |
| `openspec/` | Proposals for larger changes. |

## Planned

- A visual front end. Much of Kubernetes is hard to see, such as which selector finds which Pod, or
  where a request stops. The plan is to draw the manifests and the traffic of a lab next to its task,
  building on [Technoscaper](https://github.com/dan-petty/technoscaper). None of it is built. The
  catalog is there so that it can load the labs as they are.

## This repository holds no private data

It is public. It holds no secret and no value of one environment: no real host name, no private
address and no inventory. Tests and documents use `example.com` and the RFC 5737 addresses. The
private-data guard of CI refuses the rest.

## Checks

`.github/workflows/ci.yml` runs on each pull request and each push to `main`. Its check jobs call the
reusable workflows of [dan-petty/github-workflows](https://github.com/dan-petty/github-workflows),
which run in its devtools image. `CI gate` needs each of them. To run a check yourself, use these
commands from the repository root:

| Job | Command |
| --- | --- |
| Ansible | `ansible-lint` in `ansible/`, and `tests/test-ansible-collection.sh` |
| Workflows / Lint | `actionlint`, `git ls-files -z '*.sh' \| xargs -0 shellcheck`, `zizmor --offline .github/` and `git ls-files -z '*.yaml' '*.yml' \| xargs -0 yamllint --strict` |
| Repository checks | `tests/test-labs.sh` |
| Labs | `tests/run-answers.sh EXAM [N...]` |

`Labs` (`.github/workflows/labs.yml`) is the test that matters most. It builds the clusters, checks
that untouched labs score 0, runs the commands of each answer and expects 100 of 100. It runs when a
lab or a lab tool changes and once a week. `Labs gate` reports its result on each pull request, and it
passes when no lab changed. The labs depend on other people's registries, so an outage there can hold
back a change of a lab.

When a check fails for a temporary cause, such as a registry that didn't answer, `Rerun transient`
(`.github/workflows/rerun-transient.yml`) runs its failed jobs again, one time. It leaves a failed
test as it is.

CodeQL scans each pull request too, and a pull request can merge only after its scan has reported.
It comes from the CodeQL default setup in the settings of the repository, so it has no workflow file
here, and `Rerun transient` doesn't cover it.

Run `pre-commit install` once in each clone to get the hooks of `.pre-commit-config.yaml`.

## Releases

[release-please](https://github.com/googleapis/release-please-action) reads the Conventional Commit
titles on `main` and opens a pull request with the next version. Merging it creates the tag `vX.Y.Z`.
Pin a tag, never `main`. The virtual machine clones the tag of the collection that you installed.

## Contributing

Corrections and new labs are welcome. Please keep each task original, and describe a problem that you
could meet in a cluster at work. [labs/README.md](labs/README.md) shows what a lab needs.

## License

[MIT](LICENSE). Kubernetes, CKA, CKS and CKAD are marks of The Linux Foundation, used here only to say
which topics a set covers.
