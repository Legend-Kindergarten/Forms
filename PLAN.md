# Plan

Tracks what we are working on. Tick items as they are finished and add a line to the progress log.

**Current phase:** 1, codebase cleanup
**Next step:** publish step 2 (ask before pushing), then step 3

## Decisions

| Topic | Decision |
| --- | --- |
| Order of work | Clean up the codebase now. Finish booking after the complaints side of the admin app is done. |
| Cleanup depth | Focused: same architecture and packages, no full restructure. |
| Links | One link per form: `https://legend-kindergarten.github.io/Forms/#/Complaints` and `#/Booking`. |
| Base link | Opens complaints while booking is hidden, then booking once it is ready. |
| Old links | Never shared with parents, so no redirects. |
| Publishing | GitHub Actions builds on a push to `source-code` and publishes to `main`. |
| After sending a complaint | Keep the success panel and add a "send another complaint" button. |
| Booking | A simple request. Staff follow up by WhatsApp or phone, outside this app. |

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
- [ ] Publish to `main` (ask before pushing)

### Step 3: Shared code
- [ ] Move form fields, headings and the success panel from `complaints` to `shared`
- [ ] Use one page layout, form card and submit button for both forms
- [ ] Extract the Egyptian phone validator, now duplicated in both forms
- [ ] Give each form its own text controllers instead of the common `FormMixin` set
- [ ] Let `DateField` be required and validated (it always shows "optional" now)

### Step 4: Complaint form fixes
- [ ] Add the "send another complaint" button, which opens a clean form
- [ ] Fix `resetComplaintAttributes`: it sets the contact preference to `'call'`, which is not a dropdown option
- [ ] Create the cubit per page, so an old success panel does not stay after switching forms

### Step 5: Tests and publishing
- [ ] Test the validators, complaint cubit and routes (`test/widget_test.dart` is empty)
- [ ] Add the GitHub Actions workflow
- [ ] Add the Supabase values as repository secrets (done by the repo owner)
- [ ] Replace the default title and description in `web/index.html` and `web/manifest.json`, and the default `web/favicon.png` (the custom title and favicon exist only on `main`)
- [ ] Rewrite the outdated README

## Phase 2: booking form (on hold)

Starts when the complaints side of the admin app is done.

- [ ] Agree on the tracking columns the admin app needs
- [ ] Create a `bookings` table: anyone can submit, only approved employees can read. Leave `complaints` and `profiles` unchanged.
- [ ] Complete `BookingModel`, then add the repo and cubit
- [ ] Finish the form fields:
  - Required: child's name, birth date, father's name, father's phone
  - Optional: mother's name, address, bus, health and other notes
- [ ] Decide whether the address is required when the parent asks for the bus (suggested: yes)
- [ ] Add validation, sending and the success panel
- [ ] Turn the booking switch on, which also makes booking the base link

## Progress log

- 2026-12-27: Interview finished, plan agreed, `PLAN.md` and `CLAUDE.md` created.
- 2026-12-27: Step 1: work committed, remote changed to `Forms`, site rebuilt for `/Forms/` and tested locally. Published to `main` as `e7337b6`.
- 2026-12-27: Step 2: booking hidden behind `AppConstants.bookingEnabled`, routes cleaned up. All links tested in the browser with booking off and on. Not published yet.
