# Plan

Tracks what we are working on. Tick items as they are finished and add a line to the progress log.

**Current phase:** 1, codebase cleanup
**Next step:** have the school review the English texts, then phase 2 when the admin app is ready

## Decisions

| Topic | Decision |
| --- | --- |
| Order of work | Clean up the codebase now. Finish booking after the complaints side of the admin app is done. |
| Cleanup depth | Same packages, no full rewrite. Features follow clean architecture: `data`, `domain`, `presentation`. |
| Links | One link per form: `https://legend-kindergarten.github.io/Forms/#/Complaints` and `#/Booking`. |
| Base link | Opens complaints while booking is hidden, then booking once it is ready. |
| Old links | Never shared with parents, so no redirects. |
| Publishing | GitHub Actions builds on a push to `source-code` and publishes to `main`. |
| After sending a complaint | Keep the success panel and add a "send another complaint" button. |
| Booking | A simple request. Staff follow up by WhatsApp or phone, outside this app. |
| Saved answers | Choices are saved with the same values in both languages: Arabic for complaint type and contact, and class names such as `KG 1`. The admin database matches on them. |

## Phase 1: codebase cleanup

### Step 1: Fix the live site and save current work
- [x] Commit the current uncommitted changes as a starting point
- [x] Point the local git remote at the renamed `Forms` repo
- [x] Rebuild with `--base-href /Forms/` (the old build used `/App/`, which returned 404)
- [x] Publish to `main` (ask before pushing) and check that the live site loads

### Step 2: Routing
- [x] Add one switch that hides booking, including its header button and direct link (`AppConstants.bookingEnabled`)
- [x] Open complaints from the base link while booking is hidden
- [x] Remove the trailing slashes from the route paths
- [x] Send unknown links to the default form
- [x] Publish to `main` (ask before pushing)

### Step 3: Clean architecture and shared code
- [x] Split complaints into `data`, `domain` and `presentation`
- [x] Move the booking model to `domain` (its `data` layer comes with the `bookings` table)
- [x] Move form fields, headings and the success panel to `shared`
- [x] Use one page layout, form card and submit button
- [x] Use one phone field and one set of validators
- [x] Give each form its own text controllers
- [x] Let `DateField` be required and validated, and open the date picker itself
- [x] Publish to `main` (ask before pushing)

### Arabic and English
- [x] Add a language switch to the header, starting in Arabic and remembered on the device
- [x] Translate every text, including the hidden booking form
- [x] Decide what is saved: always the Arabic value, whatever language the parent uses
- [x] Use the English complaint type labels from `complaint_types.label_en` in the "Legend Test" project
- [ ] Have the school review the English texts, mainly the agreement and the privacy notice
- [x] Publish to `main` (ask before pushing)

### Step 4: Complaint form fixes

Before this step, `ComplaintCubit` was shared by the whole app and stayed in `ComplaintSuccess` after a send, so the only way back to the form was reloading the page.

- [x] Provide the cubit per page: `@injectable` instead of `@lazySingleton`, with its `BlocProvider` around `ComplaintScreen` instead of in `main.dart`. `LocaleCubit` stays app-wide.
- [x] Add a "send another complaint" button to the success panel, with Arabic and English texts. Keep `SuccessPanel` shared, because booking will use it too.
- [x] The button resets the cubit and opens a clean form: empty fields, no choices, unticked agreement.
- [x] Fix `resetComplaintAttributes`: it is unused, and it sets the contact preference to `'call'`, which is not a dropdown option and would break the form. Reset to the same starting state the constructor uses.
- [x] Remove what is no longer needed: the unused `ComplaintInitial` state, and `_resetForm` if the new flow replaces it.
- [x] The missing choice check in `submitComplaint` compares with `""`, but an unset choice is `null`. The form catches it first, so fix the check or remove it.
- [x] Extend `complaint_form_test.dart`: send, press the button, check the form is clean, and send a second complaint.
- [x] Publish to `main` (ask before pushing)

Done when: a parent can send two complaints in a row without reloading, in both languages.

### Step 5: Tests and publishing
- [x] Test the validators, complaint repo and complaint form
- [x] Test the routes with `AppRouter(bookingEnabled: ...)`: base link, `/Complaints`, `/Booking` and an unknown link, with booking off and on. The expected results are in "Links" below.
- [x] Copy the custom favicon from `main` to `web/favicon.png` in a small size (the one on `main` is 1799 x 1799 and 2.2 MB)
- [x] Set the title and description in `web/index.html` and `web/manifest.json` (the title on `main` is misspelled "Legend Kindergarte"). The owner chose "Legend | Complaints Form", with a different title for each form.
- [x] Add the GitHub Actions workflow: on a push to `source-code`, run analyze and tests, build with `--base-href /Forms/`, and publish the build to `main`
  - Use the Flutter version the project is built with now, 3.50.1.
  - `env.g.dart` is committed, so a plain build needs no secrets. The owner agreed to build from it.
  - Check that a push made by the workflow triggers the GitHub Pages build. If it doesn't, publish through the Pages actions instead.
  - Ask before the first run, because it changes the live site.
- [x] Add the Supabase values as repository secrets: not needed
- [x] Rewrite the outdated README
- [x] Update "Publishing by hand" in `CLAUDE.md` once the workflow works

Done when: a push to `source-code` updates the live site, and the title and favicon come from `web/`.

#### Links

| Link | Booking off | Booking on |
| --- | --- | --- |
| Base link | Complaints | Booking |
| `#/Complaints` | Complaints | Complaints |
| `#/Booking` | Complaints | Booking |
| Unknown link | Complaints | Booking |

### Spam protection
- [x] Explain the database's spam limit in both languages and keep the answers
- [x] Publish to `main` (ask before pushing)

## Phase 2: booking form (on hold)

Starts when the complaints side of the admin app is done.

- [ ] Agree on the tracking columns the admin app needs
- [ ] Create a `bookings` table: anyone can submit, only approved employees can read. Leave `complaints` and `profiles` unchanged.
- [ ] Complete the `Booking` entity, then add its data layer, use case and cubit
- [ ] Finish the form fields:
  - Required: child's name, birth date, father's name, father's phone
  - Optional: mother's name, address, bus, health and other notes
- [ ] Decide whether the address is required when the parent asks for the bus (suggested: yes)
- [ ] Add validation, sending and the success panel
- [ ] Fit the language and form buttons in the header on phones, where there is no room for both
- [ ] Confirm the booking page title, now "Legend | Booking Form"
- [ ] Turn the booking switch on, which also makes booking the base link. Update the title and description in `web/index.html` and `web/manifest.json` to suit both forms.

## When the admin database is copied to "Legend"

- [ ] Convert the existing complaints: old status names, and test values such as `kg2` and `activities`
- [ ] Update the status values in the `Complaint` entity to `new`, `in_progress`, `resolved`, and remove `parentFollowUp`
- [ ] Send a test complaint from the live form

## Progress log

- 2026-12-27: Interview finished, plan agreed, `PLAN.md` and `CLAUDE.md` created.
- 2026-12-27: Step 1: work committed, remote changed to `Forms`, site rebuilt for `/Forms/` and tested locally. Published to `main` as `e7337b6`.
- 2026-12-27: Step 2: booking hidden behind `AppConstants.bookingEnabled`, routes cleaned up. All links tested in the browser with booking off and on. Published to `main` as `5be57c3`.
- 2026-12-27: Step 3: features split into clean architecture layers, shared form widgets and validators added, 8 tests added. Published to `main` as `fbe38ee`.
- 2026-12-27: Checked the "Legend Test" database (read only). The form's choices and saved columns match it.
- 2026-12-27: Arabic and English added, with tests for switching, remembering and saved values. Checked on desktop and mobile. Published to `main` as `fbe38ee`.
- 2026-12-27: The owner tested the live form by hand and confirmed it works. Notes for steps 4 and 5 written for a new session.
- 2026-12-27: Step 4: "send another complaint" button added, and the complaint cubit now belongs to the page. Tested with two complaints in a row in both languages, and checked on desktop and mobile with fake data. Published to `main` as `d974bdf`.
- 2026-12-27: Step 5: route tests, page titles, small favicon, Legend home screen icons, publishing workflow and new README added. The workflow's build and publish commands were tried in a clean copy without `.env`. The first run on GitHub worked and published `f56c615` to `main` as `531ee63`.
- 2027-01-01: Spam limit message added on the local branch `feature/spam-protection`. Tested with the real limit on "Legend Test", then published.
