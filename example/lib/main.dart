import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  // The function of Flutter that replaces setPathUrlStrategy(), the one of this package. Outside the web it does
  // nothing.
  usePathUrlStrategy();
  runApp(const _ExampleApp());
}

class _ExampleApp extends StatelessWidget {
  const _ExampleApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Path URL strategy',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo)),
      // Opens on /details, because on / the address has no "#" even without the call above.
      initialRoute: '/details',
      routes: {
        '/': (_) => const _ExamplePage(),
        '/details': (_) => const _ExamplePage(),
      },
    );
  }
}

class _ExamplePage extends StatelessWidget {
  const _ExamplePage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Path URL strategy')),
      body: const Center(
        child: Text('On the web, the path in the address bar has no "#".'),
      ),
    );
  }
}
