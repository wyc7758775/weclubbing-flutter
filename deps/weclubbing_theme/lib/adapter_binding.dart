part of 'weclubbing_theme.dart';

/// 运行应用
void runWBAdapterApp(Widget app) {
  WBAdapterBinding.ensureInitialized()
    // ignore: invalid_use_of_protected_member
    ..scheduleAttachRootWidget(app)
    ..scheduleWarmUpFrame();
}

/// 绑定
class WBAdapterBinding extends WidgetsFlutterBinding {
  /// 构造
  static WidgetsBinding ensureInitialized() {
    if (WidgetsBinding.instance == null) WBAdapterBinding();
    return WidgetsBinding.instance!;
  }

  @override
  ViewConfiguration createViewConfiguration() {
    // 适配
    return ViewConfiguration(
      size: WBAdapter().adaptScreenSize,
      devicePixelRatio: WBAdapter().adaptScreenDevicePixelRatio,
    );
  }

  @override
  void initInstances() {
    super.initInstances();
    _instance = this;
    // 适配点击事件
    window.onPointerDataPacket = _handlePointerDataPacket;
  }

  @override
  void unlocked() {
    super.unlocked();
    _flushPointerEventQueue();
  }

  /// The singleton instance of this object.
  static GestureBinding? get instance => _instance;
  static GestureBinding? _instance;

  final Queue<PointerEvent> _pendingPointerEvents = Queue<PointerEvent>();

  void _handlePointerDataPacket(PointerDataPacket packet) {
    // We convert pointer data to logical pixels so that e.g. the touch slop can be
    // defined in a device-independent manner.
    _pendingPointerEvents.addAll(PointerEventConverter.expand(
      packet.data,
      // 适配像素比例
      WBAdapter().adaptScreenDevicePixelRatio,
    ));
    if (!locked) _flushPointerEventQueue();
  }

  /// Dispatch a [PointerCancelEvent] for the given pointer soon.
  ///
  /// The pointer event will be dispatched before the next pointer event and
  /// before the end of the microtask but not within this function call.
  @override
  void cancelPointer(int pointer) {
    if (_pendingPointerEvents.isEmpty && !locked) {
      scheduleMicrotask(_flushPointerEventQueue);
    }
    _pendingPointerEvents.addFirst(PointerCancelEvent(pointer: pointer));
  }

  void _flushPointerEventQueue() {
    assert(!locked);

    while (_pendingPointerEvents.isNotEmpty) {
      handlePointerEvent(_pendingPointerEvents.removeFirst());
    }
  }

  // @override
  // void unlocked() {
  //   super.unlocked();
  //   _flushPointerEventQueue();
  // }

  // final Queue<PointerEvent> _pendingPointerEvents = Queue<PointerEvent>();

  // void _handlePointerDataPacket(PointerDataPacket packet) {
  //   _pendingPointerEvents.addAll(
  //     PointerEventConverter.expand(
  //       packet.data,
  //       // 适配事件的转换比率
  //       WBAdapter().adaptScreenDevicePixelRatio,
  //     ),
  //   );
  //   if (!locked) _flushPointerEventQueue();
  // }

  // @override
  // void cancelPointer(int pointer) {
  //   if (_pendingPointerEvents.isEmpty && !locked) {
  //     scheduleMicrotask(_flushPointerEventQueue);
  //   }
  //   _pendingPointerEvents.addFirst(PointerCancelEvent(pointer: pointer));
  // }

  // void _flushPointerEventQueue() {
  //   assert(!locked);
  //   while (_pendingPointerEvents.isNotEmpty) {
  //     _handlePointerEvent(_pendingPointerEvents.removeFirst());
  //   }
  // }

  // // final Map<int, HitTestResult> _hitTests = <int, HitTestResult>{};

  // void _handlePointerEvent(PointerEvent event) {
  //   super.handlePointerEvent(event);
  //   // assert(!locked);
  //   // HitTestResult? result;
  //   // if (event is PointerDownEvent) {
  //   //   assert(!_hitTests.containsKey(event.pointer));
  //   //   result = HitTestResult();
  //   //   hitTest(result, event.position);
  //   //   _hitTests[event.pointer] = result;
  //   //   assert(() {
  //   //     if (debugPrintHitTestResults) debugPrint('$event: $result');
  //   //     return true;
  //   //   }());
  //   // } else if (event is PointerUpEvent || event is PointerCancelEvent) {
  //   //   result = _hitTests.remove(event.pointer)!;
  //   // } else if (event.down) {
  //   //   result = _hitTests[event.pointer];
  //   // } else {
  //   //   return; // We currently ignore add, remove, and hover move events.
  //   // }
  //   // dispatchEvent(event, result);
  // }
}
