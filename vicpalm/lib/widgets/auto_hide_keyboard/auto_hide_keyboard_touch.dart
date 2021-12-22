part of 'auto_hide_keyboard.dart';

/// 触摸回调函数类型
typedef AutoHideKeyboardTouchFunc = void Function(
    PointerEvent event, bool inSide);

/// 监听全局手势，不影响父子组件原有点击事件的分发响应流程
class AutoHideKeyboardTouch extends StatefulWidget {
  /// 构造
  const AutoHideKeyboardTouch({
    Key? key,
    this.onPanDown,
    this.onPanUp,
    required this.child,
  }) : super(key: key);

  /// 点击按下
  final AutoHideKeyboardTouchFunc? onPanDown;

  /// 点击抬起
  final AutoHideKeyboardTouchFunc? onPanUp;

  /// 子组件
  final Widget child;

  @override
  _AutoHideKeyboardTouchState createState() => _AutoHideKeyboardTouchState();
}

class _AutoHideKeyboardTouchState extends State<AutoHideKeyboardTouch>
    with RouteAware {
  /// 是否当前路由
  bool _isCurrentRoute = true;

  @override
  void initState() {
    super.initState();
    // 注册点击事件监听
    GestureBinding.instance!.pointerRouter.addGlobalRoute(_handlePointerEvent);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // 注册路由监听
    autoHideKeyboardRouteObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void dispose() {
    // 移除点击事件监听
    GestureBinding.instance!.pointerRouter
        .removeGlobalRoute(_handlePointerEvent);
    // 移除路由监听
    autoHideKeyboardRouteObserver.unsubscribe(this);
    super.dispose();
  }

  /// 跳转到下一页
  @override
  void didPushNext() {
    _isCurrentRoute = false;
  }

  /// 跳转当前页
  @override
  void didPopNext() {
    _isCurrentRoute = true;
  }

  // 点击事件监听
  void _handlePointerEvent(PointerEvent event) {
    if (!_isCurrentRoute) {
      return;
    }
    final renderObject = context.findRenderObject();
    if (renderObject is RenderBox) {
      final box = renderObject;
      final target = box.localToGlobal(Offset.zero) & box.size;
      final inSide = target.contains(event.position);
      if ((event is PointerUpEvent || event is PointerCancelEvent)) {
        widget.onPanUp?.call(event, inSide);
      } else if (event is PointerDownEvent) {
        widget.onPanDown?.call(event, inSide);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
