# Flakes

The cases of the operations `flake`, `flake-unlocked`, `flake-lock` and
`eval` (SPEC.md). Each case is `okay-NAME/` with its answer `okay-NAME.exp`,
or `fail-NAME/`, which must fail.

No case needs a network. A case with a `setup` makes its inputs when it
runs: Git repositories, archives and a registry (`lib.sh`). A case without
one has only relative inputs, so its `flake.lock` has no `narHash` and is
the same on every host. A `setup` can write the path of the copy into a
`flake.lock` (`okay-locked-*`). `make-locks` writes those locks with Nix 2.36.0;
`./expect` writes each `.exp`.

## The feature map

What a flake implementation does, and the cases for it. "No" in the last
column is a feature this suite cannot test yet.

| Feature | Operation | Cases |
|:---|:---|:---|
| **`flake.nix`** | | |
| No inputs, no lock file | `flake` | `okay-no-inputs` |
| `self`: `_type`, `outPath`, `sourceInfo`, `inputs`, `outputs` | `flake` | `okay-self` |
| `outputs` with `...`, `@args`, or one plain argument | `flake` | `okay-outputs-ellipsis`, `okay-outputs-plain-argument` |
| An input as an attribute set (`type`, `path`) | `flake` | `okay-input-attrs` |
| An input with `type` and `url`: `url` is an attribute, not a flake reference; a path as the `url` of `git`; an empty `dir` is left out | `flake`, `flake-lock` | `okay-locked-input-typed`, `okay-lock-input-typed`, `okay-lock-empty-dir` |
| `flake = false` | `flake`, `flake-lock` | `okay-non-flake-relative`, `okay-lock-flake-false`, `okay-lock-file` |
| `flake = false` and a URL: an archive extension gives `tarball`, any other name gives `file`; the extension is case-sensitive | `flake`, `flake-lock` | `okay-locked-file`, `okay-lock-file-extension` |
| `description`, `nixConfig` are no outputs | `flake` | `okay-self`, `okay-nix-config` |
| `flake.nix` is checked: an attribute set that is written as one, only known attributes, `outputs` a function, a `description` string, literal input attributes | `flake` | `fail-flake-not-an-attrset`, `fail-flake-let`, `fail-unknown-attribute`, `fail-no-outputs`, `fail-outputs-not-a-function`, `fail-description-not-a-string`, `fail-input-url-not-literal` |
| **Selecting an output** | | |
| `packages.<system>`, then `legacyPackages.<system>`, then the name | `flake FILE ATTR` | `okay-attr-packages`, `okay-attr-legacy-packages`, `okay-attr-bare` |
| A leading `.` is exact; quoted names; percent-encoding | `flake FILE ATTR` | `okay-attr-exact`, `okay-attr-quoted`, `okay-attr-percent` |
| A missing output | `flake` | `fail-attr-missing`, `fail-result-missing` |
| **Reading a lock** | | |
| `follows`: sibling, relative, deep, the root, an overridden input | `flake` | `okay-follows-*`, `okay-input-url-override` |
| A subflake and relative paths | `flake` | `okay-subflake`, `okay-non-flake-relative` |
| A lock that must change is refused | `flake` | `fail-input-not-locked`, `fail-lock-stale`, `fail-follows-missing`, `fail-follows-cycle`, `fail-url-and-follows`, `fail-path-escape` |
| A lock that is not valid | `flake` | `fail-lock-dangling-node`, `fail-lock-no-root`, `fail-lock-version`, `fail-lock-version-old`, `fail-lock-not-json` |
| **Writing a lock** | | |
| `path`: relative (no hash) and absolute (`narHash`, `lastModified`) | `flake-lock` | `okay-lock-path-relative`, `okay-lock-path-absolute` |
| `git`: the default branch, a branch, a tag, a `rev`; `ref`, `rev`, `revCount`, `lastModified` | `flake-lock` | `okay-lock-git`, `okay-lock-git-ref-rev` |
| `git` with `dir` | `flake-lock` | `okay-lock-git-dir` |
| `git` with `shallow`: no `revCount` | `flake-lock` | `okay-lock-git-shallow` |
| A dirty `git` input is not locked | `flake-lock` | `fail-lock-git-dirty` |
| `tarball` and `file` | `flake-lock` | `okay-lock-tarball`, `okay-lock-file` |
| Inputs of inputs: a relative one, one from the registry | `flake-lock` | `okay-lock-transitive`, `okay-lock-transitive-registry` |
| `follows` is written as a path | `flake-lock` | `okay-lock-follows`, `okay-lock-follows-relative` |
| The registry: an `outputs` argument, `flake:ID`, `ID/REF`, `ID/REF/REV` | `flake-lock` | `okay-lock-registry`, `okay-lock-registry-ref-rev`, `fail-lock-registry-unknown` |
| `--override-input`, also for an input of an input | `flake-lock` | `okay-lock-override-input`, `okay-lock-override-nested` |
| An input that is missing, has no `flake.nix`, or no such `ref` | `flake-lock` | `fail-lock-input-missing`, `fail-lock-not-a-flake`, `fail-lock-git-ref-missing` |
| **Evaluating without a lock** | | |
| The attributes of a fetched input: `rev`, `shortRev`, `revCount`, `lastModified`, `lastModifiedDate`, `narHash`, `outPath` | `flake-unlocked` | `okay-unlocked-git`, `okay-unlocked-tarball` |
| A dirty `git` input: `dirtyRev`, tracked files only | `flake-unlocked` | `okay-unlocked-git-dirty` |
| An input from the registry | `flake-unlocked` | `okay-unlocked-registry` |
| A stale lock is locked again | `flake-unlocked` | `okay-unlocked-stale-lock` |
| The root in a Git repository: clean, dirty, tracked files only | `flake-unlocked` | `okay-unlocked-root-git`, `okay-unlocked-root-git-dirty` |
| The root outside a repository: the whole directory | `flake-unlocked` | `okay-unlocked-root-path` |
| **`builtins.getFlake`** | | |
| A path, `path:`, `git+file:` with `ref`, `rev` and `dir`, an archive, a registry id | `eval` | `okay-get-flake-path`, `okay-get-flake-git`, `okay-get-flake-git-dir`, `okay-get-flake-tarball`, `okay-get-flake-registry` |
| It locks the inputs of the flake | `eval` | `okay-get-flake-locks-inputs` |
| A relative path, a fragment, no `flake.nix` | `eval` | `fail-get-flake-relative`, `fail-get-flake-fragment`, `fail-get-flake-not-a-flake` |
| **`builtins.fetchTree`** | | |
| `git`, `tarball`, `file`, `path`, `indirect`; attributes and a URL string | `eval` | `okay-fetch-tree-git`, `okay-fetch-tree-tarball`, `okay-fetch-tree-file`, `okay-fetch-tree-path`, `okay-fetch-tree-registry` |
| A `narHash` that does not match | `eval` | `fail-fetch-tree-nar-hash-mismatch` |
| **Not tested** | | |
| `github`, `gitlab`, `sourcehut`, `git+https`, `git+ssh`, `https` archives, `hg` | | No: they need a network |
| An input whose own `flake.lock` names an absolute path (its locks are kept) | | No: the path of the copy is in the commit |
| `nix flake update NAME`, `--recreate-lock-file`, `--no-registries` | | No |
| Git submodules, `lfs`, `exportIgnore`, `verifyCommit`, `inputs.self` | | No |
| The user and system registries, `nix registry pin` | | No: `HOME` is not writable |
| `getFlake` and `fetchTree` in pure evaluation | | No: `eval` cannot read its file in pure mode |
| `nix flake metadata`, `show`, `check`, `archive`, `prefetch`, `init`, `new`, `clone` | | No: their output is Nix's own format |
| `nixConfig` applied to the evaluation | | No |
| The `experimental-features` gate: without `flakes` or `fetch-tree`, `builtins` has no `fetchTree`, and `getFlake` fails | | No: every case runs with `nix-command flakes` on |

## `okay-*` with a checked-in lock

| Case | What | Source |
|:---|:---|:---|
| `follows-sibling` | an input of an input follows a root input | |
| `follows-relative` | a `follows` in B is relative to B; a `follows` to a `follows` | `follow-paths.sh` |
| `follows-overload` | B's D follows `C/D`, and the root overrides B's C | `follow-paths.sh`, NixOS/nix#8819 |
| `follows-deep` | `inputs.B.inputs.C.inputs.D.follows` | `follow-paths.sh` |
| `follows-root` | `follows = ""`: the root flake itself | |
| `input-url-override` | the root gives B's input C another url | `follow-paths.sh`, NixOS/nix#9143 |
| `non-flake-relative` | `flake = false` and a url without `path:` | `follow-paths.sh` |
| `subflake` | a subflake with an input of its own, and `self` | `relative-paths-lockfile.sh` |

The sources are in `tests/functional/flakes` of Nix 2.36.0.

## `fail-*`: a lock Nix would have to change

Each is `okay-follows-sibling` with one change.

| Case | Change |
|:---|:---|
| `input-not-locked` | the lock has no entry for input `c` |
| `lock-stale` | `flake.nix` asks for `./d`, the lock has `./c` |
| `follows-missing` | a `follows` to a node path that is not there |
| `follows-cycle` | two `follows` that lead to each other |
| `lock-dangling-node` | a root input names a node that is not there |
| `lock-no-root` | `root` names a node that is not there |
| `lock-version`, `lock-version-old` | version 8, version 4 |
| `lock-not-json` | the lock is cut short |
| `path-escape` | a relative path that leaves the root flake |
| `url-and-follows` | an input with both a url and a `follows` |
