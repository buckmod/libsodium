# buckmod/libsodium

Use `libsodium//:sodium` for the full Linux library. GNU Make and the
upstream configure script build both link variants with position-independent
code. The upstream version and codec tests use their in-memory harness.

## Use the port

In a Linux Buckmod workspace, add the package from the Registry and use `libsodium//:sodium`
in the consumer's `deps`. Include `<sodium.h>` from application code.

```sh
./buckmod add buckmod/libsodium@1.0.23.1 --yes
```

The port pins the [upstream archive](https://download.libsodium.org/libsodium/releases/libsodium-1.0.23.tar.gz) by SHA-256.
The final version component in `1.0.23.1` identifies the port revision.

## Verify

Install DotSlash and the compiler under `/usr/bin`. The consumer script
creates a separate workspace and checks both static and shared link styles.

```sh
./buck2 mod check
for compiler in clang gcc; do
    ./buck2 test //tests: -c cxx.compiler=$compiler
    tests/consumer.sh "$compiler"
done
```
