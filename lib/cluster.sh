# shellcheck shell=bash
# The kind clusters of an exam: create them, load the images, plant the start state of each lab.

check_host() {
  need docker kind kubectl helm openssl
  docker info >/dev/null 2>&1 || die "Docker doesn't answer. Start it first."
  local f=/proc/sys/fs/inotify/max_user_instances
  if [ -r "$f" ] && [ "$(cat "$f")" -lt 512 ]; then
    die "Your system allows few file watchers, and the clusters may not start. Run this once, then start again:
  sudo sysctl fs.inotify.max_user_instances=512 fs.inotify.max_user_watches=524288"
  fi
}

# load CLUSTER IMAGE...: pull each image once and copy it into the cluster.
load() {
  local c=$1 i p f
  shift
  f="$(mktemp)"
  p="linux/$(docker version -f '{{.Server.Arch}}')"
  for i in "$@"; do
    docker image inspect "$i" >/dev/null 2>&1 || docker pull -q "$i" >/dev/null || die "Could not pull $i"
    { docker save --platform "$p" "$i" -o "$f" 2>/dev/null && kind load image-archive --name "$c" "$f" >/dev/null 2>&1; } ||
      kind load docker-image --name "$c" "$i" >/dev/null 2>&1 ||
      echo "Could not preload $i. The cluster will pull it by itself."
  done
  rm -f "$f"
}

# create_cluster NAME IMAGE WORKERS. LAB_KIND_PATCH can name a file with more kind configuration.
create_cluster() {
  local n=0
  {
    printf 'kind: Cluster\napiVersion: kind.x-k8s.io/v1alpha4\nnodes:\n- role: control-plane\n  image: %s\n' "$2"
    while [ "$n" -lt "$3" ]; do printf -- '- role: worker\n  image: %s\n' "$2"; n=$((n + 1)); done
    if [ -n "${LAB_KIND_PATCH:-}" ]; then cat "$LAB_KIND_PATCH"; fi
  } | kind create cluster --name "$1" --config - -q || die "kind could not create the cluster $1."
  kubectl --context "kind-$1" wait node --all --for=condition=Ready --timeout=120s >/dev/null
  # A hook for a test machine, such as one whose kernel needs another network policy plugin.
  if [ -n "${LAB_AFTER_CLUSTER:-}" ]; then "$LAB_AFTER_CLUSTER" "$1"; fi
}

# run_part LAB_FOLDER FILE: run prepare.sh, setup.sh or fault.sh of a lab, when the lab has it.
run_part() {
  HERE=$1
  # shellcheck source=/dev/null
  if [ -f "$HERE/$2" ]; then . "$HERE/$2"; fi
}

# wait_ready NAMESPACE: each Deployment is rolled out and each Pod is ready.
wait_ready() {
  if [ -n "$(k -n "$1" get deploy -o name)" ]; then q k -n "$1" rollout status deploy --timeout=150s; fi
  if [ -n "$(k -n "$1" get pod -o name)" ]; then q k -n "$1" wait pod --all --for=condition=Ready --timeout=150s; fi
}

# union WORD...: each word once, in the order of its first use.
union() { printf '%s\n' "$@" | awk 'NF && !seen[$0]++'; }

# up EXAM NUMBER...
up() {
  local exam=$1 n d s c name image workers used=() dirs=() clusters=() addons=() ready=()
  shift
  check_host
  for n in "$@"; do
    d="$(lab_dir "$exam" "$n")"
    dirs+=("$d")
    # A lab can use the start state of another lab. It gets the objects of that lab, not its fault.
    for s in $(list_field "$d/lab.yaml" uses_labs); do used+=("$(lab_dir "$exam" "$s")"); done
    # shellcheck disable=SC2207 # The names hold no spaces and no wildcards.
    clusters+=($(list_field "$d/lab.yaml" clusters)) addons+=($(list_field "$d/lab.yaml" addons)) ready+=($(list_field "$d/lab.yaml" ready))
  done

  mkdir -p "$LAB"
  for c in $CLUSTERS; do
    name=${c%%:*}
    if union "${clusters[@]}" | grep -qx "$name" && kind get clusters 2>/dev/null | grep -qx "$name"; then
      die "The cluster $name exists already. For a fresh start, run: ./lab down $exam"
    fi
  done
  echo "Building the clusters. The first time also downloads the images..."
  for c in $CLUSTERS; do
    name=${c%%:*} workers=${c##*:} image=${c#*:}
    image=${image%:*}
    if union "${clusters[@]}" | grep -qx "$name"; then
      create_cluster "$name" "$image" "$workers"
      s="IMAGES_${name//-/_}"
      # shellcheck disable=SC2086 # A list of images.
      if [ "$name" = "$exam" ]; then load "$name" $IMAGES; elif [ -n "${!s:-}" ]; then load "$name" ${!s}; fi
    fi
  done
  for c in ${TOOL_IMAGES:-}; do
    if grep -qsF "${c%%:*}" "${dirs[@]/%//task.md}" "${dirs[@]/%//check.sh}" "${dirs[@]/%//files/image/Dockerfile}"; then
      docker image inspect "$c" >/dev/null 2>&1 || docker pull -q "$c" >/dev/null || echo "Could not pull $c"
    fi
  done

  echo "Adding the start state of each lab..."
  mapfile -t dirs < <(union "${used[@]}" "${dirs[@]}" | sort)
  for d in "${dirs[@]}"; do run_part "$d" prepare.sh; done
  for c in $(union "${addons[@]}"); do
    run_part "$ROOT/labs/$exam/addons" "$c.sh"
    if [ -f "$ROOT/labs/$exam/addons/$c.yaml" ]; then q k apply -f "$ROOT/labs/$exam/addons/$c.yaml"; fi
  done
  for d in "${dirs[@]}"; do
    if [ -d "$d/files" ]; then cp -R "$d/files/." "$LAB/"; fi
    if [ -d "$d/manifests" ]; then q k apply -f "$d/manifests"; fi
    run_part "$d" setup.sh
  done
  echo "Waiting for the apps..."
  for n in $(union "${ready[@]}"); do wait_ready "$n"; done
  for n in "${CHOSEN[@]}"; do run_part "$(lab_dir "$exam" "$n")" fault.sh; done
  for c in $CLUSTERS; do
    if union "${clusters[@]}" | grep -qx "${c%%:*}"; then kubectl config use-context "kind-${c%%:*}" >/dev/null; break; fi
  done
  [ "$SETUP_FAILED" = 0 ] || die "Not everything was set up. Run ./lab down $exam and try again."
}

# down EXAM: delete the clusters and the task files of an exam. Nothing else is touched.
down() {
  local c
  need kind
  for c in $CLUSTERS; do kind delete cluster --name "${c%%:*}"; done
  rm -rf "${LAB:?}"
}
