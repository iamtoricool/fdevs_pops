import 'package:flutter/material.dart';

import 'pops.dart';
import 'overlay_types.dart';

/// Extension on FPops for convenience dialog methods.
extension FPopsDialogExtension on FPops {
  /// Shows a dialog overlay with the given parameters.
  void showDialog({
    required String id,
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    Color? barrierColor,
  }) {
    final config = OverlayConfig(
      builder: builder,
      type: OverlayType.dialog,
      alignment: Alignment.center,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
    );
    show(id, config);
  }
}

/// Extension on FPops for convenience snackbar methods.
extension FPopsSnackBarExtension on FPops {
  /// Shows a snackbar overlay with the given parameters.
  void showSnackBar({
    required String id,
    required WidgetBuilder builder,
    Duration? autoHideDuration = Durations.medium4,
  }) {
    final config = OverlayConfig(
      builder: (context) {
        return SizedBox(
          width: double.maxFinite,
          child: Material(child: builder(context)),
        );
      },
      type: OverlayType.snackbar,
      alignment: Alignment.bottomCenter,
      barrierDismissible: false,
      autoHideDuration: autoHideDuration,
    );
    show(id, config);
  }
}

/// Extension on FPops for convenience custom overlay methods.
extension FPopsCustomExtension on FPops {
  /// Shows a custom overlay with the given parameters.
  void showCustom({
    required String id,
    required WidgetBuilder builder,
    Alignment alignment = Alignment.center,
    bool barrierDismissible = false,
    Color? barrierColor,
  }) {
    final config = OverlayConfig(
      builder: builder,
      type: OverlayType.custom,
      alignment: alignment,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor,
    );
    show(id, config);
  }
}
