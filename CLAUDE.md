# CLAUDE.md

Forms web app for Legend American Kindergarten, built with Flutter web and hosted on GitHub Pages. It holds a complaint form (working) and a booking form (unfinished, on hold). Parents use it without an account. Staff handle submissions in a separate admin app that shares the same Supabase project.

## Tracking work

- `PLAN.md` holds the agreed plan, decisions and progress. Read it before starting work.
- After finishing each step:
  1. Tick its items in `PLAN.md`, update "Next step" and add a line to the progress log.
  2. Update this file so it describes the code as it is now.

## Commands

```
flutter pub get
flutter gen-l10n
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run -d chrome
flutter build web --release --base-href /Forms/
```

- Run `build_runner` after changing routes, `@injectable` classes or `Env`. Never edit `*.g.dart`, `*.gr.dart` or `*.config.dart` by hand.
- Code generation needs a `.env` file with `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`. Never commit `.env`. A new clone or worktree does not have it, but `env.g.dart` is committed, so building and testing still work without it.
- The base path must match the GitHub repo name, `Forms`. Otherwise the live page cannot load its files.
- In Git Bash, set `MSYS_NO_PATHCONV=1` before the build command, or `/Forms/` is turned into a Windows path. PowerShell is fine.

## Branches

- `source-code`: the Flutter source. Work here.
- `main`: only the built web files, served by GitHub Pages. Never merge source into it, and ask before pushing to it.

## Publishing

Pushing to `source-code` changes the live site, so ask the owner before pushing. Changes to `.md` files alone do not publish.

- `.github/workflows/publish.yml` runs analyze and tests, builds, pushes the build to `main`, starts the GitHub Pages build and waits until the live site has it.
- It uses the committed generated code, including `env.g.dart`, so it needs no secrets. Commit generated files after changing them.
- When upgrading Flutter, change the version in the workflow too.
- `auto_route` is fixed at 11.1.0 and its generator at 10.5.0, because newer ones need a newer Flutter than 3.41.9. Upgrade them together with Flutter.
- Browsers may keep the old version for 10 minutes.
- By hand, only if the workflow is broken: run the release build, check out `origin/main` in a temporary git worktree, replace all its files with `build/web`, then commit and push to `main`.

## Structure

```
lib/
  core/                 DI, env, routing, theme, errors, validation, localization
  features/<feature>/
    domain/             entities, repository interfaces, use cases
    data/               models, data sources, repository implementations
    presentation/       cubit, screens, widgets
  shared/widgets/
    form/               fields, form card, submit button, success panel
    layout/             page layout, header, footer
test/                   mirrors lib/
```

Booking has no `data` layer yet. It comes with the `bookings` table.

### Layer rules

- `domain` is plain Dart: no Flutter, no Supabase, no imports from `data` or `presentation`, and no `app_imports.dart`.
- `data` implements the `domain` interfaces. Only data sources talk to Supabase. Import files directly, not through `app_imports.dart`.
- `presentation` calls use cases and never imports `data`. That is why `app_imports.dart` does not export the `data` files.
- The flow is cubit -> use case -> repository interface -> repository implementation -> data source.

### Common changes

- New complaint field: entity, `ComplaintModel` (including `toSubmissionJson`), then the form. It also needs a database column.
- New form: add a feature with the three layers, use `FormPageLayout` and `FormCard`, then add a route.
- Different backend: write a new data source. Nothing else changes.

## Conventions

- State: `flutter_bloc` cubits with sealed state classes. Form cubits are `@injectable` and belong to their page: the screen implements `AutoRouteWrapper` and provides the cubit in `wrappedRoute`. Only `LocaleCubit` is app-wide.
- After sending: `SuccessPanel` replaces the form, and its button resets the cubit, which builds a new, empty form.
- Dependency injection: `get_it` with `injectable`.
- Repositories return `Either<Failure, T>` from `dartz`. `Failure` and the cubit states have no text. Widgets pick the message.
- Routing: `auto_route` with hash URLs, one route per form (`#/Complaints`, `#/Booking`). Unknown links open the default form.
- Booking switch: `AppConstants.bookingEnabled`. While false, booking has no route or header button and every link opens complaints. Setting it to true makes booking the default page.
- Imports: `presentation` and `shared` files import `core/manager/app_imports.dart`. Export new presentation, domain and shared files there.
- Page titles: each form passes its `pageTitle` to `FormPageLayout`. The title in `web/index.html` shows only until the app loads, and is the same for every link.
- Styling: use `AppColors`, `AppStyles` and the size extensions `.wd`, `.hg`, `.rd` and `.fs`. The mobile breakpoint is `context.isMobile` (under 600 px).
- Forms: put checks in `Validators`. `TwoColumnFields` handles mobile and desktop widths, so pass `fullWidth` only for fields that always need a whole row.
- Texts: Arabic (default) and English, in `core/localization/l10n/app_ar.arb` and `app_en.arb`. Add every new text to both, run `flutter gen-l10n`, and use `context.l10n`. Never write visible text in widgets or cubits.
- Language: `LocaleCubit` holds it and remembers it on the device.
- Checks come from `context.validators`, so their messages follow the language.
- Tests: use `FakeComplaintDataSource`, and register the cubit in `getIt` because the screen gets it from there. Never send test data to the real database.

## Database

- Two Supabase projects: "Legend" is the live one this app uses. "Legend Test" is where the admin app is being built, and its schema will be copied to "Legend" later. Check new work against both.
- Always save the exact values in `AppConstants` (`complaintTypes`, `educationStages`, `contactPreference`), whatever language is shown. In "Legend Test", triggers match on them to set priority, confidentiality and who is notified. Renaming one means changing the database too. The labels shown for them are in `complaint_choices.dart`.
- The admin app depends on this schema, so do not change `complaints` or `profiles` without asking.
- `complaints`: anyone can insert, but only with the default admin values. Only approved employees can read, update or delete.
- Send only the parent's fields (`toSubmissionJson`). Do not chain `.select()` after a public insert, because parents have no read access.
- Spam limit: a trigger on `complaints` allows 5 complaints in 10 minutes and 20 a day per internet connection. It refuses with the message `too_many_complaints`, which becomes `TooManyComplaintsFailure`. An exact repeat within an hour is ignored without an error. It is on both projects.
- There is no `bookings` table yet.
