# Coil

<img src="images/coil-logo.svg" alt="Coil logo" width="160" />

Coil is a [Rattle](https://github.com/anthropics/rattle) project. The long-term goal is a web framework. This version is a small HTTP/1.1 server on TCP: it binds a port, parses one request per connection, routes by method and path, and writes a response.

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

The server listens on port 8080 by default. Pass a port as the first argument:

```bash
bazel run //:program -- 8080
```

The first standard-library build can take several minutes. The process then stays up and accepts connections until it is stopped.

From another shell on `rattle-dev`:

```bash
curl -i http://127.0.0.1:8080/health
curl -i -X POST http://127.0.0.1:8080/echo -H 'Content-Type: application/json' -d '{"n":1}'
curl -i http://127.0.0.1:8080/missing
```

Expect `200` with `{"status":"ok"}`, `200` with the echoed JSON body, and `404` for the unknown path. A malformed request, such as a request line that is not HTTP, returns `400`.

## API

```rust
let mut app = App::new();
app.get("/health", health);
app.post("/echo", echo);
app.listen(port)?;
```

Handlers take a `Request` (method, path, headers, body) and return a `Response` (status, headers, body). Routing is an exact method and path match. The sample app is:

- `GET /health` → `200` `{"status":"ok"}`
- `POST /echo` → `200` with the received JSON body, or `400` if the body is not JSON

The server is sequential: it accepts one connection, handles one request, and closes. It supports an HTTP/1.1 subset with a request line, headers, and an optional `Content-Length` body. Headers are limited to 8 KiB and bodies to 64 KiB. Oversized requests get `413`. There is no keep-alive, chunked encoding, TLS, or JSON object model. Echo only checks that the body is JSON and returns those bytes.

## Verification

The crate is in the Rust dialect (`#![dialect(Rust)]`). A passing build proves memory safety. Pure helpers such as `parse_request`, `Response::serialize`, and `json::is_json` are marked `#[never_panics]`. `App::dispatch` calls handler function pointers, whose contracts allow panics, so that function is left unmarked.

The live server has these verification limits:

- `main` listens forever, so it is outside `#[total]`
- Socket IO is unconfined. `TcpListener::bind` / `accept` and `TcpStream` `Read` / `Write` leave the bytes sent or received unclaimed
- Timeouts, liveness, and resistance to slow clients sit outside the proof
- Dialect proofs without contracts show memory safety

The earlier hello-world `specs/` and `proofs/` claimed stdout output. Those files applied to printing, so they were removed. `proofs/Lib.antt` now only supplies the default tactic for leftover `never_panics` goals. Functional contracts, such as “echo returns the request body when JSON validation succeeds,” are still open work.

Rattle’s standard library has TCP. Coil implements the request parser, router, response serializer, and JSON check.

## License

Copyright 2026 Ryan Flynn

Coil is released under the [Apache License 2.0](LICENSE).

## Layout

- `src/main.rt` — sample app and port parsing
- `src/app.rt` — `App`, route table, accept loop
- `src/http.rt` — request parse, response serialize, header lookup
- `src/json.rt` — bounded JSON validity check
- `proofs/Lib.antt` — default tactic for leftover `never_panics` goals
- `BUILD.bazel` — `rattle_binary` target `//:program`
- `MODULE.bazel` — depends on the compiler checkout at `/home/ubuntu/rattle/rattle`
- `images/coil-logo.svg` — project logo
- `LICENSE` — Apache License 2.0
