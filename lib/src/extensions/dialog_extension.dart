import 'dart:async';

import 'package:flutter/material.dart';

import '../overlay_types.dart';
import '../pops.dart';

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
