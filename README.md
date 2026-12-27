# dynamic_path_url_strategy

[![pub package](https://img.shields.io/pub/v/dynamic_path_url_strategy.svg)](https://pub.dev/packages/dynamic_path_url_strategy)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](https://opensource.org/licenses/MIT)

Removes the `#` from the URLs of a Flutter web app: `example.com/details` instead of `example.com/#/details`.

> **You no longer need this package.** Flutter has a function that does the same thing and works on every platform: `usePathUrlStrategy()`. Version 1.1.0 is the last one: it only calls that function.

## Switch to the function of Flutter

1. In your `pubspec.yaml`, replace this package with `flutter_web_plugins`, which is part of the Flutter SDK:

   ```diff
     dependencies:
   -   dynamic_path_url_strategy: ^1.0.0
   +   flutter_web_plugins:
   +     sdk: flutter
   ```

2. In your `main.dart`, change the import and the call:

   ```diff
   - import 'package:dynamic_path_url_strategy/dynamic_path_url_strategy.dart';
   + import 'package:flutter_web_plugins/url_strategy.dart';

     void main() {
   -   setPathUrlStrategy();
   +   usePathUrlStrategy();
       runApp(const MyApp());
     }
   ```

The URLs of your app stay the same, and so does the configuration of your web server.

> **Import `url_strategy.dart`, not `flutter_web_plugins.dart`.** Both have the same functions, but the second one compiles only for the web, so it breaks the builds of all the other platforms. This package was created to avoid that problem; `url_strategy.dart`, available since Flutter 2.10, does not have it.

The Flutter guide [Configuring the URL strategy on the web](https://docs.flutter.dev/ui/navigation/url-strategies) also explains how to configure the web server, and how to host an app in a subfolder.

## If you keep using this package

Your app keeps working: `setPathUrlStrategy()` is only marked as deprecated, so the analyzer shows a notice where you call it.

Update to 1.1.0 if you compile your app to Wasm (`flutter build web --wasm`). With 1.0.0 the call has no effect there, and the `#` stays in the URLs.
