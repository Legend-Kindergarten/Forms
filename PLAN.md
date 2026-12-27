# Plan

Tracks what we are working on. Tick items as they are finished and add a line to the progress log.

**Current phase:** 1, codebase cleanup
**Next step:** publish step 3 and the language switch (ask before pushing), then step 4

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
- [ ] Publish to `main` (ask before pushing)

### Arabic and English
- [x] Add a language switch to the header, starting in Arabic and remembered on the device
- [x] Translate every text, including the hidden booking form
- [x] Decide what is saved: always the Arabic value, whatever language the parent uses
- [x] Use the English complaint type labels from `complaint_types.label_en` in the "Legend Test" project
- [ ] Have the school review the English texts, mainly the agreement and the privacy notice
- [ ] Publish to `main` (ask before pushing)

### Step 4: Complaint form fixes
- [ ] Add the "send another complaint" button, which opens a clean form
- [ ] Fix `resetComplaintAttributes`: it sets the contact preference to `'call'`, which is not a dropdown option
- [ ] Create the cubit per page, so an old success panel does not stay after switching forms

### Step 5: Tests and publishing
- [x] Test the validators, complaint repo and complaint form
- [ ] Test the routes
- [ ] Add the GitHub Actions workflow
- [ ] Add the Supabase values as repository secrets (done by the repo owner)
- [ ] Replace the default title and description in `web/index.html` and `web/manifest.json`, and the default `web/favicon.png` (the custom title and favicon exist only on `main`)
- [ ] Rewrite the outdated README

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
- [ ] Turn the booking switch on, which also makes booking the base link

## When the admin database is copied to "Legend"

- [ ] Convert the existing complaints: old status names, and test values such as `kg2` and `activities`
- [ ] Update the status values in the `Complaint` entity to `new`, `in_progress`, `resolved`, and remove `parentFollowUp`
- [ ] Send a test complaint from the live form

## Progress log

- 2026-12-27: Interview finished, plan agreed, `PLAN.md` and `CLAUDE.md` created.
- 2026-12-27: Step 1: work committed, remote changed to `Forms`, site rebuilt for `/Forms/` and tested locally. Published to `main` as `e7337b6`.
- 2026-12-27: Step 2: booking hidden behind `AppConstants.bookingEnabled`, routes cleaned up. All links tested in the browser with booking off and on. Published to `main` as `5be57c3`.
- 2026-12-27: Step 3: features split into clean architecture layers, shared form widgets and validators added, 8 tests added. Not published yet.
- 2026-12-27: Checked the "Legend Test" database (read only). The form's choices and saved columns match it.
- 2026-12-27: Arabic and English added, with tests for switching, remembering and saved values. Checked on desktop and mobile. Not published yet.
