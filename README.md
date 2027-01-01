# Legend Kindergarten Forms

Web forms for parents of Legend American Kindergarten, built with Flutter web. Parents can send a complaint or feedback without an account, in Arabic or English. A booking form is in progress and hidden for now.

Live site: https://legend-kindergarten.github.io/Forms/

## Run it

You need Flutter 3.41.9.

```
flutter pub get
flutter run -d chrome
```

Submitting the form there saves to the real database. To try things out safely, use the tests:

```
flutter analyze
flutter test
```

Regenerating code with `build_runner` also needs a `.env` file with `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY`. Never commit it.

## Publish

Push to `source-code`. GitHub Actions checks the code, builds the site and publishes it. Changes to Markdown files alone do not publish.

| Branch | Holds |
| --- | --- |
| `source-code` | The Flutter source. Work here. |
| `main` | The built site only. Do not edit it by hand. |

## More

- [CLAUDE.md](CLAUDE.md): structure, conventions and database rules
- [PLAN.md](PLAN.md): plan, decisions and progress
