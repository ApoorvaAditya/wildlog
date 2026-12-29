# feature brick

Generates a complete feature in the shape described by `AGENTS.md`: always-valid
value objects, a sealed failure, a repository behind an interface with its own
storage box, use cases, a bloc whose states make "empty" explicit, a view with
accessibility, l10n and design-system (`Adaptive*`) widgets, a typed route, and tests for every layer.

```bash
fvm dart pub global activate mason_cli   # once
fvm dart pub global run mason_cli:mason get
fvm dart pub global run mason_cli:mason make feature --name "note" \
    --package <pubspec name>
```

A post-generation hook (`hooks/post_gen.dart`) wires the feature into the app,
so it compiles straight away. It is idempotent and fails loudly if an anchor it
needs is missing (the project drifted from the template):

1. `lib/infrastructure/storage/app_storage_namespace.dart`: a new value, its
   store name (spelled out: it names a file on disk), its `StorageScope` (`user` by default: erased on sign-out) and empty migrations.
2. `lib/l10n/arb/app_*.arb`: the feature's strings, in English in every file.
   **Translate the non-English files.**
3. `lib/app/app_router.dart`: the feature's `$xxxRoute`.

Then, with the build_runner watcher stopped:

```bash
fvm dart run build_runner build --workspace
fvm dart run tool/pseudo_localizations.dart   # pseudo strings for the new keys
fvm dart fix --apply    # current Dart syntax for the generated code
fvm dart analyze --fatal-infos
fvm flutter test
```

Add the new store name and scope to `test/infrastructure/storage/
app_storage_namespace_test.dart` (those tests pin them on purpose).

Verified: a generated, wired feature analyzes clean and its tests pass once
those two things are done. Run
mason from the repository root: the hook edits files relative to it.

Run mason through FVM (`fvm dart pub global run mason_cli:mason ...`): the
`mason` shim on your PATH uses your global Dart, which may be too old.
