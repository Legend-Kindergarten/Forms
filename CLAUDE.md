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
dart run build_runner build --delete-conflicting-outputs
flutter analyze
flutter test
flutter run -d chrome
flutter build web --release --base-href /Forms/
```

- Run `build_runner` after changing routes, `@injectable` classes or `Env`. Never edit `*.g.dart`, `*.gr.dart` or `*.config.dart` by hand.
- Code generation needs a `.env` file with `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`. Never commit `.env`.
- The base path must match the GitHub repo name, `Forms`. Otherwise the live page cannot load its files.
- In Git Bash, set `MSYS_NO_PATHCONV=1` before the build command, or `/Forms/` is turned into a Windows path. PowerShell is fine.
- The custom page title and favicon exist only on `main`, not in `web/`. Keep them when publishing a new build until step 5 moves them into the source.

## Branches

- `source-code`: the Flutter source. Work here.
- `main`: only the built web files, served by GitHub Pages. Never merge source into it, and ask before pushing to it.

## Structure

- `lib/core`: dependency injection, env, routing, theme, extensions, mixins
- `lib/features/<feature>`: `data` (models, repo) and `presentation` (cubit, screens, widgets)
- `lib/shared/widgets`: widgets used by both forms, such as the header and footer
- The reusable form fields are still in `features/complaints/presentation/widgets`, although booking uses them too. Moving them is step 3 of the plan.

## Conventions

- State: `flutter_bloc` cubits with sealed state classes.
- Dependency injection: `get_it` with `injectable`.
- Repos return `Either<Failure, T>` from `dartz`, with an Arabic message for the user in `Failure`.
- Routing: `auto_route` with hash URLs, one route per form (`#/Complaints`, `#/Booking`). Unknown links open the default form.
- Booking switch: `AppConstants.bookingEnabled`. While false, booking has no route or header button and every link opens complaints. Setting it to true makes booking the default page.
- Imports: files import `core/manager/app_imports.dart`. Export new files there.
- Styling: use `AppColors`, `AppStyles` and the size extensions `.wd`, `.hg`, `.rd` and `.fs`. The mobile breakpoint is `context.isMobile` (under 600 px).
- UI text is Arabic and right-to-left.

## Database

- The admin app depends on this schema, so do not change `complaints` or `profiles` without asking.
- `complaints`: anyone can insert, but only with the default admin values. Only approved employees can read, update or delete.
- Send only the parent's fields (`toSubmissionJson`). Do not chain `.select()` after a public insert, because parents have no read access.
- There is no `bookings` table yet.
