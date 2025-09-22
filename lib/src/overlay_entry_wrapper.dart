import 'package:flutter/widgets.dart';

class OverlayEntryWrapper {
  final String id;
  final OverlayEntry entry;
  final VoidCallback? onDismiss;
  final bool isDismissible;
  final Duration? animationDuration;

  OverlayEntryWrapper({
    required this.id,
    required this.entry,
    this.onDismiss,
    this.isDismissible = false,
    this.animationDuration,
  });
}
