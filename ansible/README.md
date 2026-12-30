# Ansible collection dan_petty.k8s_exam_practice

This folder is the Ansible collection `dan_petty.k8s_exam_practice`. It holds no inventory, no host
name and no value of one environment. The consumer gives the hosts and the values.

| Path | Content |
| --- | --- |
| `galaxy.yml` | The name, the version and the license of the collection. release-please writes the version and removes comments, so it has none. |
| `meta/runtime.yml` | The ansible-core versions that the collection supports. |
| `roles/lab_vm/` | The disposable virtual machine for the labs ([README](roles/lab_vm/README.md)). |
| `playbooks/lab_vm.yml` | The play of the role. It takes its hosts from the variable `target_hosts` and has no default host. |
| `tests/` | The example inventory and the test play. The build leaves them out. |

## Use the collection

Install it from git at a release tag, in the `requirements.yml` of the consumer:

```yaml
collections:
  - name: https://github.com/dan-petty/k8s-exam-practice.git#/ansible/
    type: git
    version: vX.Y.Z
```

`tests/test-ansible-collection.sh` builds the collection, installs it as a consumer does, checks the
play and renders the files of the role. It reaches no host.
