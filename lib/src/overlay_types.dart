import 'package:flutter/material.dart';

enum OverlayType { dialog, snackbar, custom }

class OverlayConfig {
  final WidgetBuilder builder;
  final OverlayType type;

  const OverlayConfig({required this.builder, required this.type});
}
