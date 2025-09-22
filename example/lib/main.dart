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
        home: HomePage(navigatorKey: _navigatorKey),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final GlobalKey<NavigatorState> navigatorKey;

  const HomePage({super.key, required this.navigatorKey});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Overlay Showcase')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                FPops.I.showDialog(
                  id: 'dialog',
                  builder: (_) => AlertDialog(
                    title: Text('Dialog'),
                    content: Text('This is a dialog.'),
                    actions: [
                      TextButton(
                        onPressed: () => FPops.I.dismiss('dialog'),
                        child: Text('OK'),
                      ),
                    ],
                  ),
                  barrierDismissible: false,
                );
              },
              child: Text('Show Dialog'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                FPops.I.showSnackBar(
                  id: 'snackbar',
                  builder: (_) => Container(
                    padding: EdgeInsets.all(16),
                    color: Colors.blue,
                    child: Text('This is a snackbar'),
                  ),
                  autoHideDuration: Duration(seconds: 3),
                );
              },
              child: Text('Show Snackbar'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                FPops.I.showCustom(
                  id: 'custom',
                  builder: (_) => Card(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Custom Overlay'),
                          Text('Some custom content here'),
                          ElevatedButton(
                            onPressed: () => FPops.I.dismiss('custom'),
                            child: Text('Close'),
                          ),
                        ],
                      ),
                    ),
                  ),
                  alignment: Alignment.center,
                  barrierDismissible: true,
                );
              },
              child: Text('Show Custom'),
            ),
          ],
        ),
      ),
    );
  }
}
