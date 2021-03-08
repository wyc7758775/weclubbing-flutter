// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// Generator: GetXRouteWriter
// **************************************************************************

import 'package:get/get.dart' as get_x;
import 'package:example/pages/page_1/page_1.dart' as module_1;
import 'package:example/bindings/binding_1.dart' as module_2;
import 'package:example/pages/page_2/page_2.dart' as module_3;
import 'package:example/bindings/binding_2.dart' as module_4;

class GetXRoutePages {
  final pages = [
    // GetPage(
    //   name: 'Any',
    //   page: () => Any(),
    //   ...,
    // ),
    get_x.GetPage(
      name: 'page1',
      page: () => module_1.Page1(),
      popGesture: true,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: null,
      bindings: null,
    ),

    get_x.GetPage(
      name: 'page11',
      page: () => module_1.Page11(),
      popGesture: true,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: null,
      bindings: [
        module_2.Binding1(),
      ],
    ),

    get_x.GetPage(
      name: 'page111',
      page: () => module_1.Page111(),
      popGesture: true,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: module_2.Binding1(),
      bindings: null,
    ),

    get_x.GetPage(
      name: 'page1111',
      page: () => module_1.Page1111(),
      popGesture: true,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: module_2.Binding1(),
      bindings: [
        module_2.Binding1(),
      ],
    ),

    get_x.GetPage(
      name: 'page2',
      page: () => module_3.Page2(),
      popGesture: true,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: module_3.Page2Binding(),
      bindings: [
        module_4.Binding2(),
      ],
    ),
  ];
}
