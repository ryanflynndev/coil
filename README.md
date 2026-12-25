# Coil

<img src="images/coil-logo.svg" alt="Coil logo" width="160" />

Coil is a [Rattle](https://github.com/anthropics/rattle) project. The long-term goal is a web framework. This first version is a proved hello-world: the build checks that `main` never panics, and that a successful run writes `hello from coil` to standard output.

Research preview. Not maintained and not accepting contributions.

> [!WARNING]
> Rattle is not security audited, so it should not be used for deployment or verification of untrusted or malicious code.

Rattle runs only on x86-64 Linux. Edit here, then build and run on the `rattle-dev` instance.

## Run

```bash
./scripts/sync-and-run.sh
```

That copies this repo to `/home/ubuntu/coil` and runs:

```bash
bazel run //:program
```

The first standard-library build can take several minutes. A passing build means the proofs checked. The program then prints `hello from coil` and exits with status 0.

## License

Copyright 2026 Ryan Flynn

Coil is released under the [Apache License 2.0](LICENSE).

## Layout

- `src/main.rt` — program entry point and IO contracts
- `specs/Lib.antt` — the greeting and the definitions those contracts use
- `proofs/` — proofs that `print` and `main` keep their contracts
- `BUILD.bazel` — `rattle_binary` target
- `MODULE.bazel` — depends on the compiler checkout at `/home/ubuntu/rattle/rattle`
- `images/coil-logo.svg` — project logo
- `LICENSE` — Apache License 2.0
