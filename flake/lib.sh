# For a case's `setup`: `. "$LIB"`. The same commands give the same bytes
# on every host, so a revision and a NAR hash can be in an expected answer.
set -euo pipefail
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_SYSTEM=/dev/null
export GIT_AUTHOR_DATE='@1000000000 +0000' GIT_COMMITTER_DATE='@1000000000 +0000'

# git, with a fixed author, date and branch name
g() {
  git -c user.name=conformance -c user.email=conformance@example.org \
    -c init.defaultBranch=main -c commit.gpgsign=false -c protocol.file.allow=always "$@"
}

# flake DIR EXPR: DIR/flake.nix with `outputs = _: { v = EXPR; }`
flake() {
  mkdir -p "$1"
  printf '{ outputs = _: { v = %s; }; }\n' "$2" > "$1/flake.nix"
}

# repo DIR: a repository with all of DIR in one commit
repo() {
  (cd "$1" && g init -q && g add -A && g commit -q -m "${2:-one}")
}

# commit DIR MESSAGE: one more commit with all of DIR
commit() {
  (cd "$1" && g add -A && g commit -q -m "$2")
}

# tgz DIR: DIR.tar.gz, with DIR as its one top directory
tgz() {
  tar --sort=name --mtime=@1000000000 --owner=0 --group=0 --numeric-owner \
    -cf - "$1" | gzip -n > "$1.tar.gz"
}

# registry NAME REF...: registry.json, which maps each flake id NAME to REF,
# a `git+file:`, `path:` or `file:` URL
registry() {
  local entries=()
  while [[ $# -ge 2 ]]; do
    entries+=("$(jq -n --arg id "$1" --argjson to "$(to_attrs "$2")" \
      '{from: {type: "indirect", id: $id}, to: $to}')")
    shift 2
  done
  printf '%s\n' "${entries[@]}" | jq -s '{version: 2, flakes: .}' > registry.json
}

to_attrs() {
  case $1 in
    git+file://*) jq -n --arg url "${1#git+}" '{type: "git", url: $url}' ;;
    path:*) jq -n --arg path "${1#path:}" '{type: "path", path: $path}' ;;
    file://*) jq -n --arg url "$1" '{type: "tarball", url: $url}' ;;
    *) echo "to_attrs: $1" >&2; return 1 ;;
  esac
}
