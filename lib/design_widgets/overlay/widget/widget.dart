import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:weclubbing/design_widgets/design_widgets.dart';

import '../overlay.dart';

part 'dialog.dart';

part 'animation.dart';

part 'attached.dart';

part 'loading.dart';

part 'notification.dart';

part 'text.dart';

///
class DSOverlayProxyInitState extends StatefulWidget {
  ///
  final Widget child;

  ///
  final VoidCallback initStateCallback;

  ///
  const DSOverlayProxyInitState({
    Key? key,
    required this.initStateCallback,
    required this.child,
  }) : super(key: key);

  @override
  _DSOverlayProxyInitStateState createState() =>
      _DSOverlayProxyInitStateState();
}

class _DSOverlayProxyInitStateState extends State<DSOverlayProxyInitState> {
  @override
  void initState() {
    widget.initStateCallback();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

///
class ProxyDispose extends StatefulWidget {
  ///
  final Widget child;

  ///
  final VoidCallback disposeCallback;

  ///
  const ProxyDispose({
    Key? key,
    required this.disposeCallback,
    required this.child,
  }) : super(key: key);

  @override
  _ProxyDisposeState createState() => _ProxyDisposeState();
}

class _ProxyDisposeState extends State<ProxyDispose> {
  @override
  Widget build(BuildContext context) {
    return widget.child;
  }

  @override
  void dispose() {
    widget.disposeCallback();
    super.dispose();
  }
}
