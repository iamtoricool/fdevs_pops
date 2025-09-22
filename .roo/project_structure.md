### Core Class Structures and Relationships

1. **OverlayManager (Singleton)**:
   - **Purpose**: Central manager for all overlay operations, providing global access without BuildContext requirements.
   - **Key Properties**:
     - `GlobalKey<NavigatorState> navigatorKey`: Reference to the app's navigator for overlay insertion.
     - `Map<String, OverlayEntryWrapper> activeOverlays`: Tracks active overlays by unique string ID.
     - `Queue<String> overlayQueue`: Manages overlay display order (FIFO for stack-like behavior).
     - `bool isInitialized`: Flag to prevent operations before proper setup.
   - **Relationships**:
     - Depends on `GlobalKey<NavigatorState>` for overlay insertion.
     - Manages instances of `OverlayEntryWrapper` for lifecycle control.

2. **OverlayInitializer (Stateless Widget)**:
   - **Purpose**: Bootstrap widget that ensures OverlayManager is properly initialized with the navigator context.
   - **Key Properties**:
     - `Widget child`: The root widget of the app (typically MaterialApp or CupertinoApp).
     - `GlobalKey<NavigatorState> navigatorKey`: Internally managed key passed to the navigator and OverlayManager.
   - **Relationships**:
     - Wraps the app's root widget.
     - Injects navigator key into the widget tree and initializes OverlayManager.

3. **OverlayEntryWrapper (Class)**:
   - **Purpose**: Wrapper around OverlayEntry to provide ID-based management and lifecycle callbacks.
   - **Key Properties**:
     - `String id`: Unique identifier for the overlay.
     - `OverlayEntry entry`: The actual Flutter OverlayEntry.
     - `VoidCallback? onDismiss`: Optional callback when overlay is dismissed.
     - `bool isDismissible`: Controls whether overlay can be dismissed by user interaction.
     - `Duration? animationDuration`: For smooth show/hide transitions.
   - **Relationships**:
     - Contained by OverlayManager's activeOverlays map.

4. **OverlayType (Enum)**:
   - **Purpose**: Defines supported overlay types for type safety and configuration.
   - **Values**: `dialog`, `snackbar`, `custom`.
   - **Relationships**:
     - Used by OverlayManager methods to determine display behavior.

5. **OverlayConfig (Class)**:
   - **Purpose**: Configuration object for overlay display parameters.
   - **Key Properties**:
     - `WidgetBuilder builder`: Function to build the overlay widget.
     - `OverlayType type`: Type of overlay (dialog, snackbar, etc.).
     - `bool barrierDismissible`: Whether tapping outside dismisses the overlay.
     - `Color? barrierColor`: Background color when overlay is shown.
     - `Alignment alignment`: Positioning for snackbar-like overlays.
     - `Duration? autoHideDuration`: For auto-dismissing overlays.
   - **Relationships**:
     - Passed to OverlayManager methods for overlay creation.

### Class Relationships Diagram

```mermaid
graph TD
    A[App Root Widget] --> B[OverlayInitializer]
    B --> C[MaterialApp/CupertinoApp]
    B --> D[OverlayManager Singleton]
    D --> E[GlobalKey<NavigatorState>]
    D --> F[Map<String, OverlayEntryWrapper>]
    F --> G[OverlayEntryWrapper]
    G --> H[OverlayEntry]
    D --> I[OverlayConfig]
    I --> J[WidgetBuilder]
```

This structure ensures:
- Singleton pattern for global access
- Clean separation between initialization and management
- Type-safe overlay configuration
- Proper lifecycle management through wrappers
- Extensibility for different overlay types