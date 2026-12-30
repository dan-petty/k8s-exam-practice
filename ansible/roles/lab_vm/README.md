# Role lab_vm

The role `dan_petty.k8s_exam_practice.lab_vm` runs the practice labs in one disposable virtual machine
on a Debian or Ubuntu host. The play `dan_petty.k8s_exam_practice.lab_vm` runs it.

## Why a virtual machine

The labs break things on purpose, and the host can be a node of a cluster that must keep working.

| Other way | Why not |
| --- | --- |
| kind on the host | It needs Docker, which changes the firewall of the host. Its nodes are privileged containers on the kernel of the host. |
| Pods in the real cluster | A cluster in a Pod also needs a privileged container, and some labs change the control plane, the nodes and cluster-wide objects. |

The virtual machine is plain QEMU in one systemd unit, with no libvirt, no bridge and no change to the
network of the host.

- **Limits:** the unit can't use more memory or CPU than its settings, never swaps, and is the first to
  stop when the host runs out of memory.
- **Network:** the virtual machine reaches the internet. The unit refuses the host itself and each
  private, shared and link-local network. The host reaches it only by SSH on one loopback address.
- **Rights:** QEMU runs with an account that has no rights on the host and can write to one folder.
- **Life:** the unit isn't enabled, so a reboot of the host leaves the virtual machine off.

The role stops before it changes anything when the host doesn't have `lab_vm_memory_mb` and 1 GiB of
free memory. A scheduler such as Kubernetes doesn't know about this memory, so stop the virtual
machine when you finish.

## Use it

```sh
ansible-playbook dan_petty.k8s_exam_practice.lab_vm -e target_hosts=<host>
ssh -t <host> sudo exam-lab                     # a shell in the folder of the labs
ssh -t <host> sudo exam-lab ./lab up cka 14     # one command
ansible-playbook dan_petty.k8s_exam_practice.lab_vm -e target_hosts=<host> -e lab_vm_state=absent
```

In the shell, use `./lab` as on your computer. `tmux` keeps a session when your connection drops.

`absent` removes the unit, the disk, the key, the account and the command. It leaves the QEMU
packages. To start from a clean machine or to change the version, run `absent` and then `present`: the
role never changes a disk that exists.

`systemctl stop exam-lab` gives the memory back and keeps the disk. When the first start fails, read
`/var/lib/exam-lab/console.log`.

## Variables

`meta/argument_specs.yml` declares each variable, and
`ansible-doc -t role dan_petty.k8s_exam_practice.lab_vm` shows them.

| Variable | Default | Content |
| --- | --- | --- |
| `lab_vm_state` | `present` | `present` or `absent`. |
| `lab_vm_version` | The tag of the collection | The release of this repository in the virtual machine. |
| `lab_vm_repository` | This repository | Where it is cloned from. |
| `lab_vm_memory_mb` | `10240` | The memory. The unit can use 1 GiB more. |
| `lab_vm_cpus` | `4` | The CPUs. |
| `lab_vm_disk_gb` | `40` | The largest size of the disk. It grows as it fills. |
| `lab_vm_image_url`, `lab_vm_image_checksum` | Debian 13 | The cloud image and its checksum. |
| `lab_vm_packages` | Docker, git and a few tools | The packages, by their Debian names. |
| `lab_vm_ssh_address`, `lab_vm_ssh_port` | `127.0.0.2`, `2222` | The way in from the host. |
| `lab_vm_dns_server` | `9.9.9.9` | A public DNS server. |
| `lab_vm_denied_networks` | The host and each private network | What the virtual machine can't reach. |
| `lab_vm_directory` | `/var/lib/exam-lab` | The folder on the host. |
| `lab_vm_accelerator` | `kvm` | `tcg` works without KVM and is only good for a test. |
| `lab_vm_ready_timeout` | `900` | The seconds that the first start can take. |
