# The format of a lab

Each folder `labs/<exam>/<number>-<name>/` is one lab. It stands alone: it names the clusters and the
add-ons that it needs, so `./lab up cka 14` builds no more than lab 14 needs.

| File | Content |
| --- | --- |
| `lab.yaml` | The description that a program reads. See below. |
| `task.md` | The task, in the words that you see. Its heading is the title of `lab.yaml`. |
| `answer.md` | One way to solve it, and why. The tests run its `bash` blocks in order. |
| `check.sh` | The checks: `ok "text" command` for a result that you had to produce, and `guard "text" command` for something that was right from the start and must stay right. |
| `manifests/` | The Kubernetes objects of the start state, applied in the order of their names. |
| `files/` | Files that the task gives you, copied to `~/exam-lab/<exam>/`. |
| `node-files/`, `cluster-files/` | Files that the scripts below copy to a node or a cluster. |
| `prepare.sh`, `setup.sh`, `fault.sh` | Optional steps before the manifests, after them, and last, when everything runs and the lab breaks it. |

`labs/<exam>/exam.sh` names the clusters, the images and the minutes of the set, and
`labs/<exam>/addons/` holds what more than one lab installs.

## lab.yaml

```yaml
id: cka-16
title: A Service that doesn't answer
exam: cka
topic: Troubleshooting
goal: Follow a request from a Service's selector to the Pod's port
points: 6
minutes: 6
clusters: [cka]       # the clusters of exam.sh that the lab needs
addons: []            # the add-ons that it needs
ready: [orders]       # the namespaces to wait for before the lab starts
uses_labs: []         # labs whose start state it builds on
```

A lab about one request can add two more keys. They let a program show the request on its way and
where it stops. Leave them out of a lab that has no request.

```yaml
request:
  from: orders/client       # namespace/name of the Pod that sends it, or `outside`
  url: http://orders
  answer: orders ok
faults:                     # one entry for each fault of the start state
  - change: The selector of the Service orders asks for tier=back-end, and the Pods have tier=backend
    error: connection refused    # what the sender sees with only this fault: the message or the HTTP status
    hint: Look at the EndpointSlice of the Service
```

Keep each value on one line, because the command reads the file with sed.

After a change to a lab, run `tools/build-catalog.py`. It checks the format and writes
`labs/catalog.json`, which adds the objects of the start state and the texts of the checks.

## A new lab

1. Take the next number of the set, and keep the points of the set at 100.
2. Write an original task. Never use a real exam question, or a text that you remember from an exam.
3. Make each check look at the result, not at the way to it. An untouched lab must score 0.
4. Run `tests/test-labs.sh`, then `tests/run-answers.sh <exam> <number>`.

A gateway can keep a connection open and hide a new NetworkPolicy. When a check sends a request
through a gateway after a policy change, restart the gateway first.
