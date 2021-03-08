import 'package:example/bindings/binding_2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:get_x_route/get_x_route.dart';

class Page2Binding extends Bindings {
  @override
  void dependencies() {}
}

@GetXRouteGetPage(name: 'page2', binding: Page2Binding, bindings: [Binding2])
class Page2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return null;
  }
}
