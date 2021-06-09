part of 'overlay.dart';

///
class DSOverlayNavigatorObserverProxy {
  ///
  void Function(Route<dynamic> route, Route<dynamic>? previousRoute)? didPush;

  ///
  void Function(Route<dynamic>? newRoute, Route<dynamic>? oldRoute)? didReplace;

  ///
  void Function(Route<dynamic> route, Route<dynamic>? previousRoute)? didRemove;

  ///
  void Function(Route<dynamic> route, Route<dynamic>? previousRoute)? didPop;

  ///
  DSOverlayNavigatorObserverProxy({
    this.didPush,
    this.didReplace,
    this.didRemove,
    this.didPop,
  });

  ///
  DSOverlayNavigatorObserverProxy.all(VoidCallback leavePageCallback) {
    didPush = (_, __) => leavePageCallback();
    didReplace = (_, __) => leavePageCallback();
    didRemove = (_, __) => leavePageCallback();
    didPop = (_, __) => leavePageCallback();
  }
}

///如果你项目有多个[Navigator], 请添加到[Navigator.observers]
class DSOverlayNavigatorObserver extends NavigatorObserver {
  static final List<DSOverlayNavigatorObserverProxy> _leavePageCallbacks = [];

  ///
  static bool debugInitialization = false;

  ///
  DSOverlayNavigatorObserver() {
    // ignore: prefer_asserts_in_initializer_lists
    assert(() {
      debugInitialization = true;
      return true;
    }());
  }

  ///
  static void register(DSOverlayNavigatorObserverProxy navigatorObserverProxy) {
    assert(
      debugInitialization,
      """
        Please initialize!
          Example:
          DSOverlayInit(
            child: MaterialApp(
              title: 'Xxxx Demo',
              navigatorObservers: [DSOverlayNavigatorObserver()],
              home: XxxxPage(),
            ),
        );
      """,
    );
    _leavePageCallbacks.add(navigatorObserverProxy);
  }

  ///
  static void unregister(
      DSOverlayNavigatorObserverProxy navigatorObserverProxy) {
    _leavePageCallbacks.remove(navigatorObserverProxy);
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final copy = _leavePageCallbacks.toList(growable: false);
    for (final DSOverlayNavigatorObserverProxy observerProxy in copy) {
      observerProxy.didPush?.call(route, previousRoute);
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    final copy = _leavePageCallbacks.toList(growable: false);
    for (final DSOverlayNavigatorObserverProxy observerProxy in copy) {
      observerProxy.didReplace?.call(newRoute, oldRoute);
    }
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final copy = _leavePageCallbacks.toList(growable: false);
    for (final DSOverlayNavigatorObserverProxy observerProxy in copy) {
      observerProxy.didRemove?.call(route, previousRoute);
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    final copy = _leavePageCallbacks.toList(growable: false);
    for (final DSOverlayNavigatorObserverProxy observerProxy in copy) {
      observerProxy.didPop?.call(route, previousRoute);
    }
  }
}
