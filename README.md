# go-template

Bare Go project scaffolding. Use as starting point for new Go services, CLIs, or libraries that follow the hexagonal slice architecture and ADR-driven workflow.

## What's Inside

- `go.mod` — Go 1.26.1 module
- `Makefile` — `fmt`, `vet`, `lint`, `test`, `test-cover`, `bench`, `clean`, `tidy`, `check`
- `.gitignore` — Go, coverage, IDE, OS, env, Claude
- `.env.example` — minimal env scaffold (`ENV=development`)
- `CLAUDE.md` — project guide for Claude Code: stack, structure, ADR workflow
- `docs/adr/` — ADR-0001 (record architecture decisions) + `template.md`

## Use as Template

```bash
gh repo create my-org/my-project --public --template emiliopalmerini/go-template --clone
cd my-project
```

Then:

1. Edit `go.mod` module path.
2. Edit `CLAUDE.md`: project overview, tech stack additions.
3. Pre-register first feature as ADR-0002 in `docs/adr/`.
4. Add `cmd/<binary>/main.go` and first slice under `internal/<slice>/`.

## Project Structure (target)

```
cmd/
  <binary>/                  # Entry points
internal/
  kernel/                    # Pure primitives (no I/O)
  platform/                  # Shared infrastructure (config, db, http, ...)
  <slice>/                   # Business capability slices
docs/adr/                    # Architecture decisions
```

Each slice:

```
internal/<slice>/
  doc.go
  domain/                    # Pure types, value objects, invariants
  ports.go                   # Interfaces the slice depends on
  contract/                  # Types exposed to other slices
  app/                       # Application service (use cases)
  adapters/                  # Repository / HTTP / etc.
```

## Common Commands

```bash
make check        # fmt + vet + lint + test
make test         # go test -v ./...
make test-cover   # Coverage report -> coverage.html
make bench        # Benchmarks
make tidy         # go mod tidy
make clean        # Remove build artifacts
```

## Workflow

1. Pre-register the spec in `docs/adr/NNNN-title.md` (inputs, outputs, edge cases, error conditions). Get approval.
2. Write tests: acceptance -> unit -> integration. Tests encode the spec.
3. Verify all tests fail (compile error or assertion failure).
4. Implement to make tests pass; commit when green.
5. Mark ADR `Accepted` once green.
6. One behavior per ADR.

## License

MIT (or replace).
