import 'dart:async';

import 'package:flutter/material.dart';

import 'pops.dart';
import 'overlay_types.dart';

/// Extension on FPops for convenience dialog methods.
extension FPopsDialogExtension on FPops {
  /// Shows a dialog overlay with the given parameters.
  Future<T?> showDialog<T>({
    required String id,
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    Color? barrierColor = Colors.black54,
    Duration? autoHideDuration,
  }) {
    final completer = Completer<Object?>();
    Widget buildDialog(BuildContext context) {
      return Stack(
        children: [
          ModalBarrier(
            color: barrierColor,
            dismissible: barrierDismissible,
            onDismiss: () => dismiss(id),
          ),
          Align(alignment: Alignment.center, child: builder(context)),
        ],
      );
    }

    final config = OverlayConfig(
      builder: buildDialog,
      type: OverlayType.dialog,
    );
    show(id, config, completer: completer);
    if (autoHideDuration != null) {
      Timer(autoHideDuration, () => dismiss(id));
    }
    return completer.future.then((value) => value as T?);
  }
}

/// Extension on FPops for convenience snackbar methods.
extension FPopsSnackBarExtension on FPops {
  /// Shows a snackbar overlay with the given parameters.
  Future<T?> showSnackBar<T>({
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
}

/// Extension on FPops for convenience custom overlay methods.
extension FPopsCustomExtension on FPops {
  /// Shows a custom overlay with the given parameters.
  Future<T?> showCustom<T>({
    required String id,
    required WidgetBuilder builder,
    Alignment alignment = Alignment.center,
    bool barrierDismissible = false,
    Color? barrierColor,
    Duration? autoHideDuration,
  }) {
    final completer = Completer<Object?>();
    Widget buildCustom(BuildContext context) {
      return Stack(
        children: [
          if (barrierDismissible || barrierColor != null)
            ModalBarrier(
              color: barrierColor,
              dismissible: barrierDismissible,
              onDismiss: () => dismiss(id),
            ),
          Align(alignment: alignment, child: builder(context)),
        ],
      );
    }

    final config = OverlayConfig(
      builder: buildCustom,
      type: OverlayType.custom,
    );
    show(id, config, completer: completer);
    if (autoHideDuration != null) {
      Timer(autoHideDuration, () => dismiss(id));
    }
    return completer.future.then((value) => value as T?);
  }
}
