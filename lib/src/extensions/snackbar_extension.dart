import 'dart:async';

import 'package:flutter/material.dart';

import '../overlay_types.dart';
import '../pops.dart';

/// Extension on FPops for convenience snackbar methods.
extension FPopsSnackBarExtension on FPops {
  /// Shows a defaut snackbar overlay with the given parameters.
  Future<T?> showDefaultSnackbar<T>({
    required String id,
    required WidgetBuilder builder,
    Duration? autoHideDuration = Durations.medium4,
  }) {
    final completer = Completer<Object?>();
    Widget buildSnackBar(BuildContext context) {
      return Align(
        alignment: Alignment.bottomCenter,
        child: SizedBox(
          width: double.maxFinite,
          child: Material(child: builder(context)),
        ),
      );
    }

    final config = OverlayConfig(
      builder: buildSnackBar,
      type: OverlayType.snackbar,
    );
    show(id, config, completer: completer);
    if (autoHideDuration != null) {
      Timer(autoHideDuration, () => dismiss(id));
    }
    return completer.future.then((value) => value as T?);
  }

  Future<T?> showSnackbar<T>({
    required String id,
    required FPopsSnackbar snackbar,
    Duration? autoHideDuration = const Duration(milliseconds: 1800),
  }) {
    final completer = Completer<Object?>();

    showDefaultSnackbar(
      id: id,
      autoHideDuration: autoHideDuration,
      builder: (context) {
        return FPopsSnackbar(child: snackbar);
      },
    );

    return completer.future.then((value) => value as T?);
  }
}

class FPopsSnackbar extends StatelessWidget {
  const FPopsSnackbar({
    super.key,
    required this.child,
    this.action,
  });
  final Widget child;
  final SnackBarAction? action;

  @override
  Widget build(BuildContext context) {
    final ThemeData(:textTheme) = Theme.of(context);
    return DefaultTextStyle.merge(
      style: textTheme.bodyMedium?.copyWith(
        color: Colors.white,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(color: Colors.red),
        child: Row(
          children: [
            Expanded(child: child),
            ?action,
          ],
        ),
      ),
    );
  }
}
