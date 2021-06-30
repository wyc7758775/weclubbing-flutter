import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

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
  final VoidCallback disposeCallback;

  ///
  const DSOverlayProxyInitState({
    Key? key,
    required this.initStateCallback,
    required this.disposeCallback,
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
  void dispose() {
    widget.disposeCallback();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

///
// class DSOverlayProxyDispose extends StatefulWidget {
//   ///
//   final Widget child;
//
//   ///
//   final VoidCallback disposeCallback;
//
//   ///
//   const DSOverlayProxyDispose({
//     Key? key,
//     required this.disposeCallback,
//     required this.child,
//   }) : super(key: key);
//
//   @override
//   _DSOverlayProxyDisposeState createState() => _DSOverlayProxyDisposeState();
// }
//
// class _DSOverlayProxyDisposeState extends State<DSOverlayProxyDispose> {
//   @override
//   Widget build(BuildContext context) {
//     return widget.child;
//   }
//
//   @override
//   void dispose() {
//     widget.disposeCallback();
//     super.dispose();
//   }
// }
