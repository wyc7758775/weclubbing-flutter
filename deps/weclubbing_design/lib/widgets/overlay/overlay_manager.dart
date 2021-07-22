// ignore_for_file: non_constant_identifier_names
part of 'overlay.dart';

///
Future<void> DSOverlaySafeRun(DSOverlayFutureFunc callback) async {
  final Completer<void> completer = Completer();
  SchedulerBinding.instance!.addPostFrameCallback((_) async {
    await callback();
    completer.complete();
  });
  SchedulerBinding.instance!.ensureVisualUpdate();
  return completer.future;
}

///
class DSOverlayManager extends StatefulWidget {
  ///
  final Widget child;

  ///
  const DSOverlayManager({Key? key, required this.child}) : super(key: key);

  @override
  _DSOverlayManagerState createState() => _DSOverlayManagerState();
}

class _IndexWidget extends StatelessWidget {
  final Widget child;

  final int index;

  const _IndexWidget({Key? key, required this.child, required this.index})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return child;
  }
}

///
class _DSOverlayManagerState extends State<DSOverlayManager> {
  final Map<String, Map<UniqueKey, _IndexWidget>> _map =
      <String, Map<UniqueKey, _IndexWidget>>{};

  final Set<UniqueKey> _pending = <UniqueKey>{};

  int _nextAddIndex = 0;

  List<_IndexWidget> get _children =>
      _map.values.fold<List<_IndexWidget>>(<_IndexWidget>[], (value, items) {
        return value..addAll(items.values);
      })
        ..sort((a, b) => a.index.compareTo(b.index));

  /// 打开的数量
  int get overlayCount {
    int count = 0;
    _map.forEach((groupKey, value) {
      if (value.isNotEmpty) {
        count += value.length;
      }
    });
    return count;
  }

  ///
  void insert(String groupKey, UniqueKey key, Widget widget) {
    DSOverlaySafeRun(() async {
      _map[groupKey] ??= {};
      final uniqueKey = UniqueKey();

      // ignore: parameter_assignments
      widget = DSOverlayProxyInitState(
        initStateCallback: () {
          _pending.remove(key);
        },
        disposeCallback: () {
          _map[groupKey]?.remove(key);
        },
        child: widget,
      );

      // ignore: parameter_assignments
      // widget = DSOverlayProxyDispose(
      //   disposeCallback: () {
      //     _map[groupKey]?.remove(key);
      //   },
      //   child: widget,
      // );
      _map[groupKey]![key] = _IndexWidget(
        key: uniqueKey,
        index: ++_nextAddIndex,
        child: widget,
      );
      _pending.add(key);
      _update();
    });
  }

  ///
  void remove(String groupKey, UniqueKey key) {
    DSOverlaySafeRun(() async {
      if (_pending.contains(key)) {
        //首桢渲染完成之前,就被删除,需要确保ProxyDispose被安装,因此要放到下一帧进行删除
        return remove(groupKey, key);
      } else {
        _map[groupKey]?.remove(key);
        _update();
      }
    });
  }

  ///
  void removeAll(String groupKey) {
    DSOverlaySafeRun(() async {
      if (_map[groupKey] == null) {
        return;
      }

      _map[groupKey]!.removeWhere((key, _) => !_pending.contains(key));
      _update();

      _map[groupKey]!.forEach((key, value) {
        return remove(groupKey, key);
      });
    });
  }

  ///
  void cleanAll() {
    DSOverlaySafeRun(() async {
      _map.forEach((groupKey, value) {
        value.removeWhere((key, _) => !_pending.contains(key));

        if (value.isNotEmpty) {
          value.forEach((key, value) {
            return remove(groupKey, key);
          });
        }
      });
      _update();
    });
  }

  void _update() {
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        widget.child,
        ..._children,
      ],
    );
  }
}
