import 'package:example/bindings/binding_1.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route/get_x_route.dart';

@GetXRouteGetPage(name: 'page1')
class Page1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return null;
  }
}

@GetXRouteGetPage(name: 'page11', bindings: [Binding1])
class Page11 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return null;
  }
}

@GetXRouteGetPage(name: 'page111', binding: Binding1)
class Page111 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return null;
  }
}

@GetXRouteGetPage(name: 'page1111', binding: Binding1, bindings: [Binding1])
class Page1111 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return null;
  }
}
