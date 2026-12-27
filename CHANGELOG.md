## 1.1.0

This is the last version, because Flutter now does the same thing itself. See "Switch to the function of Flutter" in the README.

* **Deprecated:** Use `usePathUrlStrategy()`, from `package:flutter_web_plugins/url_strategy.dart`, instead of `setPathUrlStrategy()`. The old function keeps working.
* **Bug fix:** The `#` is now also removed from the URLs of the web apps compiled to Wasm. In 1.0.0 the call had no effect there.
* **Architecture:** `setPathUrlStrategy()` now calls the function of Flutter, instead of choosing the code of each platform with its own conditional import.
* **Documentation:** The README explains how to switch to the function of Flutter, and the example app uses it.

## 1.0.0

* Initial release
* Add setPathUrlStrategy() function
* Add web and non-web implementations
* Add example project
* Add documentation
