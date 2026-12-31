# nur-packages

Nix packages for the [Nix User Repository](https://github.com/nix-community/NUR).

| Package | What it is |
|---|---|
| [loadcap](https://github.com/Ibrahem-al/loadcap) | A queue for heavy commands on one computer. When several coding agents or builds run at the same time, a command waits until there is enough CPU and memory for it. |

Without installing anything:

```console
$ nix-build https://github.com/Ibrahem-al/nur-packages/archive/main.tar.gz -A loadcap
$ ./result/bin/loadcap start
$ ./result/bin/loadcap run -- make test
```

Each push is built on x86_64 and aarch64 Linux and on Apple silicon, with nixpkgs-unstable and NixOS 26.11. Then
[test.sh](test.sh) starts loadcap and runs a job through it.

I maintain loadcap. These files were written with Claude Opus 5.6 in Claude Code.

The files in this repository are under the [MIT license](LICENSE). loadcap itself is Apache-2.0, and its dashboard contains
React (MIT).
