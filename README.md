# IOU-App

IOU helps friends track monetary and non-monetary obligations, propose settlements, receive inbox notifications, and send reminders.

The app is built in FlutterFlow with a Flutter/Dart client and Firebase services.

## Documentation

- [Developer wiki](https://github.com/RyanJohnson414/IOU/wiki)
- [Architecture](https://github.com/RyanJohnson414/IOU/wiki/Architecture)
- [Database schema](https://github.com/RyanJohnson414/IOU/wiki/Database-Schema)
- [API documentation](https://github.com/RyanJohnson414/IOU/wiki/API-Documentation)
- [Setup, branches, and deployment](https://github.com/RyanJohnson414/IOU/wiki/Development-Guide)
- [Testing and known gaps](https://github.com/RyanJohnson414/IOU/wiki/Testing-and-Known-Gaps)
- [FlutterFlow main](https://app.flutterflow.io/project/i-o-u-app-19d8h0)

Documentation was refreshed December 3, 2026 against the inspected GitHub export and live FlutterFlow main.

See the wiki overview for exact source provenance and differences.

## Run the export

Use a compatible Flutter stable SDK and the configured Firebase project.

From this repository:

```sh
flutter pub get
flutter run -d chrome
```

Make app changes in FlutterFlow and re-export. Edits only to generated Dart do not update the visual project.

Preserve documentation and tests across exports.

See the development guide before deploying backend code.
