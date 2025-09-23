import 'package:flutter/material.dart';
import 'package:fdevs_pops/fdevs_pops.dart';

void main() {
  runApp(const ShowcaseApp());
}

class ShowcaseApp extends StatefulWidget {
  const ShowcaseApp({super.key});

  @override
  State<ShowcaseApp> createState() => _ShowcaseAppState();
}

class _ShowcaseAppState extends State<ShowcaseApp> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return FPops.init(
      rootNavigatorKey: _navigatorKey,
      child: MaterialApp(
        navigatorKey: _navigatorKey,
        home: const HomePage(),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FPops Showcase')),
      body: Center(
        child: ListView(
          padding: const EdgeInsets.all(16),
          shrinkWrap: true,
          children: [
            // Snackbar Demo
            Text('Displays snackbar without `Scaffold` or `BuildContext`'),
            const SizedBox.square(dimension: 8),
            ElevatedButton(
              onPressed: () async {
                return FPops.I.showSnackbar(
                  id: 'demo_snackbar_1',
                  autoHideDuration: Duration(seconds: 2),
                  snackbar: FPopsSnackbar(
                    action: SnackBarAction(
                      label: 'Close',
                      onPressed: () {
                        return FPops.I.dismiss('demo_snackbar_1');
                      },
                    ),
                    child: const Text('This is a demo snackbar'),
                  ),
                );
              },
              child: const Text('Show Snackbar'),
            ),
          ],
        ),
      ),
    );
  }
}
