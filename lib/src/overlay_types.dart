import 'package:flutter/material.dart';

enum OverlayType { dialog, snackbar, custom }

class OverlayConfig {
  final WidgetBuilder builder;
  final OverlayType type;
  final bool barrierDismissible;
  final Color? barrierColor;
  final Alignment alignment;
  final Duration? autoHideDuration;

  const OverlayConfig({
    required this.builder,
    required this.type,
    this.barrierDismissible = false,
    this.barrierColor,
    this.alignment = Alignment.center,
    this.autoHideDuration,
  });
}
