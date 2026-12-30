## 1. Scenario-to-Solution Cheat Sheet

### Storage & Sync (Offline vs. Online)

| Scenario Clue in Exam                                 | Exact Choice                                               | Why / Key Detail                                                                                            |
| ----------------------------------------------------- | ---------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- |
| Dark-mode toggle or small setting                     | `SharedPreferences`                                        | Designed for tiny key-value settings, not structured queries.                                               |
| Login token or secret credential                      | Secure storage                                             | Sensitive auth tokens should not live in plain preferences or SQLite.                                       |
| Local list you must search, sort, or keep offline     | **Drift** (SQLite)                                         | One row per item, type-safe Dart queries (`select`, `where`, `orderBy`), survives restarts.                 |
| Offline copy of a REST/web API feed                   | **One Source of Truth** (`Web -> Sync -> Drift -> Screen`) | The screen reads only the database; failed sync keeps old saved rows and shows an error banner.             |
| Data shared/synced across multiple phones             | **Firestore**                                              | Real-time cloud collections using `.snapshots()` streams.                                                   |
| Offline behavior for Firestore data                   | Built in on mobile; **not enabled by default on web**      | Mobile caches locally and queues writes offline; Drift is unnecessary for Firestore data.                   |
| Large files (photos, PDFs)                            | **Cloud Storage** plus URL in Firestore                    | Upload the file, get its download URL, and store only the URL in Firestore. A Blaze plan may be required.   |
| Replace all cached rows or delete all completed tasks | **`batch`**                                                | Atomic, all-or-nothing writes prevent partial failures from corrupting the list.                            |
| Search text inside Firestore                          | **No full-text search**                                    | Firestore is not SQL; use `where`, `orderBy`, and `limit` and create missing indexes from the console link. |
| Add a column or rename a Drift table                  | Bump `schemaVersion` and write a **migration**             | The upgrade preserves old data without wiping the user's tasks.                                             |

### Navigation

| Scenario Clue in Exam                                     | Exact Choice                                             | Why / Key Detail                                                                |
| --------------------------------------------------------- | -------------------------------------------------------- | ------------------------------------------------------------------------------- |
| Simple mobile push/back with constructor data             | `Navigator.push` + `MaterialPageRoute` + `Navigator.pop` | Pages sit on a stack; pages underneath keep their state                         |
| Named routes (`MaterialApp.routes` / `pushNamed`)         | Know their **limits**                                    | No URL parameters and messy data passing                                        |
| App runs on web / needs URL-style paths like `/detail/42` | **GoRouter** (`MaterialApp.router`)                      | Supports `:id` via `s.pathParameters['id']!` and works on the web               |
| Navigate into a detail page and allow Back                | `context.push('/detail/$id')`                            | Keeps previous pages underneath in the stack so `context.pop()` returns cleanly |
| Jump directly to a tab/location (like typing a URL)       | `context.go('/settings')`                                | Replaces the location and rebuilds the stack for that path                      |

### Widgets & Red-Screen Fixes

| Scenario Clue / Error in Exam                   | Exact Fix / Widget                                 | Why / Key Detail                                                                           |
| ----------------------------------------------- | -------------------------------------------------- | ------------------------------------------------------------------------------------------ |
| `Unbounded height` (`ListView` inside `Column`) | Wrap `ListView` in `Expanded`                      | Gives the list a finite constraint (size limit from the parent)                            |
| `Overflowed by N pixels`                        | `Expanded`, `Wrap`, or scrollable widget           | Prevents children from exceeding screen/parent bounds                                      |
| `No MaterialApp / Navigator`                    | Use a `context` below `MaterialApp`                | Navigation lookups require an ancestor `MaterialApp`                                       |
| `setState` after dispose                        | Cancel timers in `dispose()`                       | Stops callbacks from firing on a disposed (removed from memory) widget                     |
| `ParentDataWidget` error                        | Move `Expanded`/`Positioned` into its valid parent | Each layout helper only works inside its matching parent (e.g., `Row`/`Column` or `Stack`) |
| `Undefined class Timer`                         | Add `import 'dart:async';`                         | `Timer` is not exported from Flutter Material widgets                                      |
| Long dynamic list / reordering items            | `ListView.builder` + `Keys`                        | Builds rows on demand and keeps `State` attached to the right widget                       |
| Consistent app colors/styles                    | `Theme.of(context)` + `ColorScheme.fromSeed`       | Define the theme once rather than hard-coding colors everywhere                            |

## 2. Five-Step Blueprint for Full Marks

When you face a scenario question on the exam, hit these five points in order so you do not miss anything the professor expects:

1. **Storage choice & justification:** Explicitly name whether each piece of data belongs in `SharedPreferences`, secure storage, Drift, Firestore, or Cloud Storage—and _why_.
2. **Data flow & offline behavior:** State what the screen listens to (`StreamProvider` over `watch()` or `.snapshots()`) and what happens when the network drops or a sync fails.
3. **Navigation:** Choose `Navigator.push`/`pop` vs. `GoRouter`, specify the path/parameter if using GoRouter, and state `context.push` vs. `context.go`.
4. **Widgets & state updates:** Name the exact UI widgets (`ListView.builder`, `Expanded`, `LinearProgressIndicator`, banner `Container`, filter chips, dialogs, `CheckboxListTile`) and explain why you avoid manual `setState` list edits when streams handle reactivity (automatic screen updates).
5. **Security / failure guard:** Add the relevant Firestore rule, `where` clause, `batch`, `schemaVersion` migration, or red-screen fix.

## 3. Practice Exam Scenarios & Model Answers

### Scenario A: Offline-First Posts / News Reader

> _A campus news app fetches articles from a REST API, must still display and keyword-search previously loaded articles in flight mode after a restart, show a warning banner if refresh fails, open `/detail/:id` on both mobile and web, and currently crashes with "Unbounded height" when placing a search bar above the list._

- **Offline storage (One Source of Truth):** Store API results in a Drift table (`CachedPosts`) using the server's `id` as the `primaryKey` (not `autoIncrement`), because each post must remain uniquely identifiable across syncs. Replace cached rows inside a `batch` (`deleteAll` + `insertAll`) so a failed write never leaves a half-updated table.
- **Sync & error handling:** Use two streams—one for the Drift query `watchPosts(query)` (`p.title.contains(query)` when non-empty) and one for sync status (`SyncState` with `syncing`, `error`, and `lastSync`). On `WebServiceException`, keep old database rows untouched and only store the error message. The screen reads _only_ from Drift—never directly from the web service.
- **Online storage:** None required if the app only consumes a read-only external web API; you only add Firestore if articles must sync user-created data across phones.
- **Widgets & layout fix:** Build the screen with a `Column` containing `if (sync.syncing) const LinearProgressIndicator()`, `if (sync.error != null)` showing an amber `Container` banner (`'Offline: showing saved data. ${sync.error!}'`), a `TextField` updating `searchQueryProvider`, and **`Expanded`** wrapping `posts.when(...)` with `ListView.builder` (fixing the unbounded height error).
- **Navigation:** Use `GoRouter` with `MaterialApp.router` and route `/detail/:id` reading `s.pathParameters['id']!`. On `ListTile.onTap`, call `context.push('/detail/${post.id}')` so the user gets web-compatible URLs while keeping the list underneath for `context.pop()`.

```dart
class CachedPosts extends Table {
  IntColumn get id => integer()();
  IntColumn get userId => integer()();
  TextColumn get title => text()();
  TextColumn get body => text()();

  @override
  Set<Column> get primaryKey => {id};
}

Future<void> replaceAllPosts(List<CachedPostsCompanion> rows) {
  return batch((b) {
    b.deleteAll(cachedPosts);
    b.insertAll(cachedPosts, rows);
  });
}

final _router = GoRouter(routes: [
  GoRoute(path: '/', builder: (c, s) => const HomeScreen()),
  GoRoute(
    path: '/detail/:id',
    builder: (c, s) => DetailScreen(id: s.pathParameters['id']!),
  ),
]);

```

### Scenario B: Multi-Device Personal Task App with Attachments

> _Users sign in and sync tasks across multiple phones, toggle dark mode, upload PDF receipts, filter tasks by All/Open/Done, rename a task title, delete all completed tasks in one tap, and must never see or alter another user's data. When tapping a task row, users report the Back button no longer returns to the list._

- **Storage split:** Store the dark-mode flag in `SharedPreferences`, the auth/login token in secure storage, tasks in **Firestore** under `/users/{uid}/tasks/{taskId}`, and PDF receipts in **Cloud Storage** (upload file, store the returned download URL in Firestore; verify whether the project needs the Blaze plan).
- **Offline behavior:** On mobile, Firestore automatically keeps a local copy and queues writes offline—so Drift is unnecessary for Firestore task data. If the app must also work offline on **web**, note that Firestore web offline support is not enabled by default.
- **Queries & writes:** Use a different `where` filter per filter chip (e.g., `.where('done', isEqualTo: false)`) plus `.limit(50)` to cut reads and cost; if Firestore throws a missing-index error after adding `orderBy`, click the console link in the error to create the index. For renaming a single task, use `.update({'title': title})` (changes only named fields), **not** `.set(...)` (replaces the whole document). For clearing all completed tasks, query `.where('done', isEqualTo: true).get()`, queue `batch.delete(d.reference)`, and call `await batch.commit()` so deletion is atomic (all-or-nothing).
- **Security rules:** Enforce ownership and validation on the server (never leave test mode on after lab 1). If the UI hits `permission-denied`, verify sign-in state and rule conditions.
- **Widgets:** Use filter chips (All/Open/Done), `CheckboxListTile` or swipe-to-delete for a single item, a dialog + pencil icon for renaming, and a broom icon triggering the batch delete. Use `Theme.of(context)` with `ColorScheme.fromSeed` for dark-mode styling.
- **Navigation bug fix:** The app likely used `context.go('/detail/${task.id}')`, which replaces the stack. Switch to `context.push('/detail/${task.id}')` so the previous screen stays underneath and `context.pop()` works.

```rules
match /users/{uid}/tasks/{taskId} {
  allow read, delete:
    if request.auth != null && request.auth.uid == uid;
  allow create, update:
    if request.auth != null
    && request.auth.uid == uid
    && request.resource.data.title is string
    && request.resource.data.title.size() > 0
    && request.resource.data.title.size() <= 80;
}

```

### Scenario C: Debugging & Schema-Upgrade Crisis on a Drift App

> _An existing Drift `TodoItems` app needs a new `priority` column without losing saved user tasks. Meanwhile: (1) marking one item done flips every row to done; (2) `_$AppDatabase` shows a red underline; (3) the web build logs a 404 or wipes data on restart; and (4) a countdown widget throws "setState after dispose".\_

- **Adding `priority` safely:** Edit the `TodoItems` table class, bump `schemaVersion` from `1` to `2`, and write a migration (one-time upgrade per device). Only clear app/site data during development—never in a real app holding user data.
- **Every row flipping on update:** The `update(todoItems)` call is missing `.where((t) => t.id.equals(id))`. Always put `where` first, then `.write(TodoItemsCompanion(done: Value(done)))`.
- **Red `_$AppDatabase` line:** `build_runner` has not been run yet. Run `dart run build_runner build --delete-conflicting-outputs` to regenerate `.g.dart` (which holds `TodoItem`, `TodoItemsCompanion`, and `_$AppDatabase`). Never edit `.g.dart` directly.
- **Web 404 / vanished data:** Ensure `sqlite3.wasm` and the worker file exist in `web/` with matching versions and exact filenames (note your slides list `drift_worker.dart.js` on slide 5 and `drift_worker.js` on slide 7—match what your `DriftWebOptions` points to). Always run Flutter web with the same `--web-port=5000` so browser storage persists (stays saved) across runs.
- **`setState` after dispose:** Cancel any active `Timer` inside `dispose()` (and ensure `import 'dart:async';` is present if `Timer` is undefined).

## 4. High-Yield Exam Traps (Quick Check)

- **`get()` vs. `watch()` in Drift:** `get()` runs the query once and returns a `Future<List<T>>`; `watch()` returns an auto-updating `Stream<List<T>>` that re-emits whenever the table changes through Drift APIs—so the screen never goes stale (outdated).

- **Why the screen reads only from the DB (not the API):** Offline works by design, startup/reads are fast because data is already on the phone, and a failed sync keeps the previous valid data instead of showing a blank error screen.

- **Exit-ticket rule line:** `request.auth != null && request.auth.uid == uid` is what keeps one user out of another user's tasks, running on the server so the client app cannot bypass it.

- **Drift provider cleanup:** Use `ref.onDispose(db.close)` inside `databaseProvider` so the single database instance closes cleanly; use `ref.watch` for streams and `ref.read` inside button callbacks.

- **Security hygiene:** API keys and keystores must never be committed to GitHub.
