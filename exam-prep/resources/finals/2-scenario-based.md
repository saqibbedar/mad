### Scenario 1: Campus Lost & Found (Android, iOS & Web) — 20 marks | ~10 min

A university club is building a Lost & Found app for **Android, iOS, and Web**:

* Signed-in students post found items (`title` 1–80 characters, `location`, a **photo**, and `claimed: false`), browse items across phones, and later mark *their own* item as `claimed: true` without replacing its `title` or photo.
* Only the owner may edit or delete their item; other signed-in students should not be able to modify or delete it.
* Students want to type a keyword (like `"charger"`) to search item descriptions, and the app must still work offline on **both** phones **and** web browsers.
* Each device should remember one accent-color preference locally, plus keep the user's login token safe.
* The developer currently uses `MaterialApp.routes` (Named Routes) for `/item`, which broke when trying to share direct web links like `/item/904`.
* Two crashes remain:
1. Tapping **Report Found** (from a button using a `BuildContext` inside the same `build` method that creates `MaterialApp`) throws `No MaterialApp / Navigator`.
2. Placing a `Positioned` badge directly inside a `Row` on the item card throws a `ParentDataWidget` error.


* Right before launch, Firestore is still in **test mode**, and the team pushed their Firebase API keys and Android keystore to a public GitHub repository.

**Answer:**

1. **(a) Storage split:** Where does every piece of data live (accent toggle, login token, item records, photos), and what cost/plan check applies to photos?
2. **(b) Offline & search caveats (important limits):** How does offline mode differ between mobile and web here, and what is the problem with keyword search on descriptions?
3. **(c) Firestore operations & rules:** Which write method marks `claimed: true` safely (and what would the wrong one do?), what belongs in your Firestore security rule (including validation), and what should happen to test mode and the GitHub repo?
4. **(d) Navigation:** Why did Named Routes fail, what should replace them, and how would you open `/item/904` vs. switch to a main section like `/settings`?
5. **(e) Red-screen fixes:** Give the exact fix for both crashes.

---

### Scenario 2: Solar-Panel Field Technician App (Android Only) — 20 marks | ~10 min

A maintenance company needs an **Android-only** app for technicians inspecting solar sites with **zero cell signal**:

* Currently, a junior dev stores all inspection reports inside **one giant JSON text string** on the phone, fetches the master equipment checklist from a slow company web API directly inside the UI widget, and calls `setState()` after every tap. Searching for `"inverter"` or toggling one item forces loading and rewriting the entire text; losing signal leaves a blank screen with a timeout error.
* The app needs **two local tables**:
* Technician notes: auto-numbered ID, note text (1–120 characters), and a `resolved` boolean defaulting to `false`.
* Cached master checklist: IDs come from the company server and must stay identical and unique across refreshes.


* Clicking a checklist item only opens a mobile detail page and goes back while preserving the list's scroll/filter state underneath—no web app or shareable URLs are planned.
* Three bugs remain:
1. A long site address inside a horizontal `Row` crashes the layout with `Overflowed by N pixels`.
2. Reordering checklist items leaves checkboxes attached to the wrong row.
3. Adding a 5-minute countdown fails to compile with `Undefined class Timer` (and technicians often press Back while the timer is still running).



**Answer:**

1. **(a) Replacing the old design:** Give the concrete reasons (tied to the failures above) why the single-text file and direct API-in-UI setup fail, and describe the replacement architecture.
2. **(b) Local database design & sync:** Describe how you set up both tables (highlighting how their primary keys differ), what code-generation step produces the helper/row classes (and which file you never edit), and how the screen updates automatically without `setState()`—including what happens when a refresh fails.
3. **(c) State & resource cleanup:** How do you expose the database and live list to the screen, when do you use `watch` vs. `read`, and how do you make sure the database closes cleanly?
4. **(d) Navigation:** Pick the simplest suitable navigation approach and justify why it fits better than the alternatives for this app.
5. **(e) UI & compiler fixes:** Give the exact fix for each of the 3 bugs (plus the edge case when the technician presses Back mid-countdown).

---

### Scenario 3: SplitBill Pre-Release Triage (Sorting Out Urgent Problems) — 15 marks | ~7 min

You are reviewing **SplitBill** before launch. Give the exact diagnosis and fix for each item:

1. **Filtered & sorted Firestore feed:** The screen wants **only the latest 30** unsettled expenses (`settled == false`), sorted newest-first. After adding sorting to the filter, Firestore throws an error in the console. How do you fix the error and keep read costs low?
2. **Bulk cleanup:** Pressing "Archive All Settled" currently loops through rows and deletes them one by one. What pattern guarantees **all or nothing**?
3. **CSV export vs. live home screen:** One button needs the expenses list **once** to export a CSV; the home screen needs to update **live** whenever an expense changes. Name the two Drift methods and explain the difference.
4. **Live table change:** 2,000 real users already have data saved. Product wants to rename column `note` to `description` and add `category`. What must you do—and what must you *never* do?
5. **Broken Back button & messy styling:** Tapping an expense navigates to `/expense/55` in GoRouter, but pressing Back does not return to the filtered home screen. Also, developers hardcoded hex colors into 14 buttons. Fix both.
6. **Chrome testing issues:** On Flutter Web, refreshing/restarting the app wipes saved Drift data, and the browser console shows a `404` for Drift's web assets. State both exact fixes.
