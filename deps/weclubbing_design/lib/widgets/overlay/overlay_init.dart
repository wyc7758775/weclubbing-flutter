part of 'overlay.dart';

final GlobalKey<DSOverlayManagerState> _key =
    GlobalKey<DSOverlayManagerState>();

///
DSOverlayManagerState get dsOverlayManager {
  assert(_key.currentState != null);
  return _key.currentState!;
}

///
class DSOverlayWidgetsBindingObserver with WidgetsBindingObserver {
  DSOverlayWidgetsBindingObserver._() : _listener = <DSOverlayPopTestFunc>[] {
    WidgetsBinding.instance!.addObserver(this);
  }

  final List<DSOverlayPopTestFunc> _listener;

  static final DSOverlayWidgetsBindingObserver _singleton =
      DSOverlayWidgetsBindingObserver._();

  ///
  static DSOverlayWidgetsBindingObserver get singleton => _singleton;

  ///
  VoidCallback registerPopListener(DSOverlayPopTestFunc popTestFunc) {
    _listener.add(popTestFunc);
    return () {
      _listener.remove(popTestFunc);
    };
  }

  @override
  Future<bool> didPopRoute() async {
    if (_listener.isNotEmpty) {
      final clone = _listener.reversed.toList(growable: false);
      for (final DSOverlayPopTestFunc popTest in clone) {
        if (popTest()) return true;
      }
    }
    return super.didPopRoute();
  }
}

/// ignore: non_constant_identifier_names
TransitionBuilder DSOverlayInit() {
  // 确保提前初始化,保证WidgetsBinding.instance.addObserver(this);的顺序

  // ignore: unnecessary_statements
  DSOverlayWidgetsBindingObserver._singleton;
  return (_, Widget? child) {
    return DSOverlayManager(key: _key, child: child!);
  };
}
