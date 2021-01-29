// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// Generator: GetXRouteWriter
// **************************************************************************

import 'package:get/get.dart' as get_x;
import 'package:example/bindings/binding_1.dart';
import 'package:example/bindings/binding_2.dart';
import 'package:example/pages/page_1/page_1.dart';
import 'package:example/pages/page_2/page_2.dart';

class GetXRoutePages {
  final pages = [
    // GetPage(
    //   name: 'Any',
    //   page: () => Any(),
    //   ...,
    // ),
    get_x.GetPage(
      name: 'page1',
      page: () => Page1(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: null,
      bindings: [
        Binding1(),
      ],
    ),

    get_x.GetPage(
      name: 'page11',
      page: () => Page11(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: null,
      bindings: null,
    ),

    get_x.GetPage(
      name: 'page2',
      page: () => Page2(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: Page2Binding(),
      bindings: [
        Binding2(),
      ],
    ),
  ];
}
