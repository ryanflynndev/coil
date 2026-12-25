# Coil

![Coil logo](images/coil-logo.svg)

Coil is a Rattle project. The long-term goal is a web framework. This first version is a hello-world `main` so the toolchain is easy to learn.

Rattle runs only on x86-64 Linux. Edit here, then build and run on the `rattle-dev` instance.

## Run

```bash
./scripts/sync-and-run.sh
```

That copies this repo to `/home/ubuntu/coil` and runs:

```bash
bazel run //:program
```

The first standard-library build can take several minutes.

## Layout

- `src/main.rt` — program entry point
- `BUILD.bazel` — `rattle_binary` target
- `MODULE.bazel` — depends on the compiler checkout at `/home/ubuntu/rattle/rattle`
- `images/coil-logo.svg` — project logo
