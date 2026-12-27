// Not flutter_web_plugins.dart: it exports the same functions, but it compiles only for the web, so it would break the
// builds of all the other platforms.
import 'package:flutter_web_plugins/url_strategy.dart';

/// Removes the `#` from the URLs of a web app: `example.com/details` instead of `example.com/#/details`.
///
/// Call it once in `main`, before `runApp`:
///
/// ```dart
/// void main() {
///   setPathUrlStrategy();
///   runApp(const MyApp());
/// }
/// ```
///
/// On the other platforms it does nothing, so the same `main` works everywhere.
///
/// It only calls [usePathUrlStrategy], which is part of Flutter and works in the same way. It is still here for the
/// apps that already use it: new code should call the function of Flutter directly.
@Deprecated(
  'Call usePathUrlStrategy() from package:flutter_web_plugins/url_strategy.dart instead. '
  'Flutter now does this itself, and this package is no longer maintained.',
)
void setPathUrlStrategy() => usePathUrlStrategy();
