import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import '../../bindings/binding_2.dart';

export '../../bindings/binding_2.dart';

class Page2Binding extends Bindings {
  @override
  void dependencies() {}
}

@GetXRouteGetPage(name: 'page2', binding: Page2Binding, bindings: [Binding2])
class Page2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(width: 0, height: 0);
  }
}
