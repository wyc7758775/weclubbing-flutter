import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import '../../bindings/binding_1.dart';

export '../../bindings/binding_1.dart';

const page1Name = 'page1';
const popGesture = false;
const fullscreenDialog = false;
const maintainState = false;
const opaque = false;

@GetXRouteGetPage(
  name: page1Name,
  popGesture: popGesture,
  fullscreenDialog: fullscreenDialog,
  maintainState: maintainState,
  opaque: opaque,
)
class Page1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 0, height: 0);
  }
}

@GetXRouteGetPage(
  name: 'page11',
  popGesture: false,
  fullscreenDialog: false,
  maintainState: false,
  opaque: false,
  bindings: [Binding1],
)
class Page11 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 0, height: 0);
  }
}

@GetXRouteGetPage(name: 'page111', binding: Binding1)
class Page111 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 0, height: 0);
  }
}

@GetXRouteGetPage(name: 'page1111', binding: Binding1, bindings: [Binding1])
class Page1111 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 0, height: 0);
  }
}
