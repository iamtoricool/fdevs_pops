import 'package:flutter/material.dart';
import 'dart:collection';
import 'dart:async';
import 'overlay_types.dart';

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
  final activeOverlays = <String, ({Completer<Object?>? completer, OverlayEntry entry})>{};
  Queue<String> overlayQueue = Queue<String>();
  bool isInitialized = false;

  /// Shows an overlay with the given id and config.
  void show(String id, OverlayConfig config, {Completer<Object?>? completer}) {
    if (!isInitialized || navigatorKey?.currentState == null) {
      throw StateError('FPops is not initialized. Call init() first.');
    }
    if (isOverlayOpen(id)) {
      dismiss(id);
    }
    final entry = OverlayEntry(builder: config.builder);
    activeOverlays[id] = (completer: completer, entry: entry);
    overlayQueue.add(id);
    navigatorKey!.currentState!.overlay!.insert(entry);
  }

  /// Dismisses the overlay with the given id.
  void dismiss<T>(String id, [T? result]) {
    final data = activeOverlays.remove(id);
    if (data != null) {
      data.completer?.complete(result);
      try {
        data.entry.remove();
      } catch (e) {
        // Ignore if entry was not properly inserted (e.g., in tests with mocks)
      }
      overlayQueue.remove(id);
    }
  }

  /// Checks if an overlay with the given id is currently active.
  bool isOverlayOpen(String id) {
    return activeOverlays.containsKey(id);
  }

  /// Clears all overlays.
  void clearAll() {
    for (final data in activeOverlays.values) {
      try {
        data.entry.remove();
      } catch (e) {
        // Ignore if entry was not properly inserted (e.g., in tests with mocks)
      }
    }
    activeOverlays.clear();
    overlayQueue.clear();
  }
}
