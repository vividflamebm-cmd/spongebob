# TapLine account storage

The Android and iOS builds use the default Firestore database selected by the generated Firebase options. The guest tab shell reads local samples only. Authentication changes replace the signed-in subtree and its two Firestore subscriptions.

| Document | Contents |
| --- | --- |
| `users/{uid}` | Household name, comma-separated members and taps, routine, preference flags and an array of catalog product IDs |
| `users/{uid}/readings/{autoId}` | Tap, server timestamp, hardness and dissolved solids in ppm, chlorine in mg/L, pH and an optional integer score |

New accounts start empty. Saving a field merges it into the profile. Bookmarks use atomic array updates. Add catalog IDs to the allowed list in `firestore.rules` before releasing new products. Saved preferences record the user's choices. The app does not deliver notifications or publish zone data.

Signed-in readings come from manual entry. Guests use a simulated probe. Trends starts with the newest 30 readings, and the chart compares up to seven measurements from the latest tap in the loaded history.

In-app account deletion reauthenticates the owner, deletes readings in batches, deletes the profile and then deletes the Auth user. These operations are not atomic. A failure can leave the Auth account with partially deleted data. Deleting an Auth user directly in the Firebase console bypasses app cleanup.

## Verification

Run `flutter test` for UI and account switching. Run the following from this directory with Java 21 and the Firebase CLI to verify the local rules. The test targets the emulator only.

```sh
firebase emulators:exec --only firestore --project demo-tapline "node tool/rules_test.mjs"
```
