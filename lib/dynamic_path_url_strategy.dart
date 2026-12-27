/// Removes the `#` from the URLs of a Flutter web app.
///
/// Flutter now does it itself, on every platform: new code should call `usePathUrlStrategy()` from
/// `package:flutter_web_plugins/url_strategy.dart`. The README explains how to switch.
///
/// This file is the whole public API: import it instead of the files in `src/`.
///
/// ```dart
/// import 'package:dynamic_path_url_strategy/dynamic_path_url_strategy.dart';
/// ```
library;

export 'src/url_strategy/set_path_url_strategy.dart';
