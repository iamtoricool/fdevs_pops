import 'dart:async';

import 'package:flutter/material.dart';

import '../pops.dart';
import '../overlay_types.dart';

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
