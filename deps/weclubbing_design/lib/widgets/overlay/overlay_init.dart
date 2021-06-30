// ignore_for_file: non_constant_identifier_names

part of 'overlay.dart';

final GlobalKey<_DSOverlayManagerState> _key =
    GlobalKey<_DSOverlayManagerState>();

///
_DSOverlayManagerState get dsOverlayManager {
  assert(_key.currentState != null);
  return _key.currentState!;
}

///
class DSOverlayWidgetsBindingObserver with WidgetsBindingObserver {
  /// 监听
  DSOverlayWidgetsBindingObserver._() : _listener = <DSOverlayPopTestFunc>[] {
    WidgetsBinding.instance!.addObserver(this);
  }

  /// 监听
  final List<DSOverlayPopTestFunc> _listener;

  /// 工厂
  static final DSOverlayWidgetsBindingObserver _singleton =
      DSOverlayWidgetsBindingObserver._();

  /// 工厂
  static DSOverlayWidgetsBindingObserver get singleton => _singleton;

  /// 路由出栈监听
  VoidCallback registerPopListener(DSOverlayPopTestFunc popTestFunc) {
    _listener.add(popTestFunc);
    return () {
      _listener.remove(popTestFunc);
    };
  }

  /// 路由出栈
  @override
  Future<bool> didPopRoute() async {
    if (_listener.isNotEmpty) {
      final clone = _listener.reversed.toList(growable: false);
      for (final DSOverlayPopTestFunc popTest in clone) {
        if (popTest()) {
          return true;
        }
      }
    }
    return super.didPopRoute();
  }
}

/// 确保提前初始化，保证 [WidgetsBinding.instance.addObserver] 的顺序
TransitionBuilder DSOverlayInit() {
  // ignore: unnecessary_statements
  DSOverlayWidgetsBindingObserver._singleton;
  return (_, Widget? child) {
    return DSOverlayManager(key: _key, child: child!);
  };
}
