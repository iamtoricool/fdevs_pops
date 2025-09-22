import 'package:flutter/material.dart';
import 'dart:collection';
import 'dart:async';
import 'overlay_types.dart';
import 'overlay_entry_wrapper.dart';

/// Internal class for managing overlays in Flutter.
class FPops {
  FPops._();
  static FPops? _instance;
  static FPops get I => _instance!;

  /// Initializes the overlay manager with the provided navigator key.
  static Widget init({
    required GlobalKey<NavigatorState> rootNavigatorKey,
    required Widget child,
  }) {
    _instance ??= FPops._()
      ..navigatorKey = rootNavigatorKey
      ..isInitialized = true;

    return child;
  }

  GlobalKey<NavigatorState>? navigatorKey;
  Map<String, OverlayEntryWrapper> activeOverlays = {};
  Queue<String> overlayQueue = Queue<String>();
  bool isInitialized = false;

  /// Shows an overlay with the given id and config.
  void show(String id, OverlayConfig config) {
    if (!isInitialized || navigatorKey?.currentState == null) {
      throw StateError('FPops is not initialized. Call init() first.');
    }
    final entry = OverlayEntry(
      builder: (context) {
        final child = config.builder(context);
        final alignedChild = Align(alignment: config.alignment, child: child);
        if (config.barrierDismissible) {
          return Stack(
            children: [
              ModalBarrier(
                color:
                    config.barrierColor ?? Colors.black.withValues(alpha: 0.5),
                dismissible: config.barrierDismissible,
                onDismiss: () => dismiss(id),
              ),
              alignedChild,
            ],
          );
        } else {
          return alignedChild;
        }
      },
    );
    final wrapper = OverlayEntryWrapper(
      id: id,
      entry: entry,
      onDismiss: () {
        overlayQueue.remove(id);
        activeOverlays.remove(id);
      },
      isDismissible: config.barrierDismissible,
    );
    activeOverlays[id] = wrapper;
    overlayQueue.add(id);
    navigatorKey!.currentState!.overlay!.insert(entry);
    if (config.autoHideDuration != null) {
      Timer(config.autoHideDuration!, () => dismiss(id));
    }
  }

  /// Dismisses the overlay with the given id.
  void dismiss(String id) {
    final wrapper = activeOverlays.remove(id);
    if (wrapper != null) {
      wrapper.entry.remove();
      overlayQueue.remove(id);
    }
  }

  /// Clears all overlays.
  void clearAll() {
    for (final wrapper in activeOverlays.values) {
      try {
        wrapper.entry.remove();
      } catch (e) {
        // Ignore if entry was not properly inserted (e.g., in tests with mocks)
      }
    }
    activeOverlays.clear();
    overlayQueue.clear();
  }
}
