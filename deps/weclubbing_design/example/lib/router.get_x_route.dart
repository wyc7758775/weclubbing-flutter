// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// Generator: GetXRouteWriter
// **************************************************************************

import 'package:get/get.dart' as get_x;
import 'package:weclubbing_design_example/design_widget_example.dart'
    as module_1;
import 'package:weclubbing_design_example/pages/search_example.dart'
    as module_2;

class GetXRoutePages {
  final pages = [
    // GetPage(
    //   name: 'Any',
    //   page: () => Any(),
    //   ...,
    // ),
    get_x.GetPage(
      name: '/',
      page: () => module_1.DesignWidgetExample(),
      popGesture: true,
      transition: get_x.Transition.cupertino,
      fullscreenDialog: false,
      maintainState: true,
      opaque: true,
      binding: null,
      bindings: [],
      middlewares: [],
    ),

    get_x.GetPage(
      name: 'designWidgetSearchExample',
      page: () => module_2.SearchExample(),
      popGesture: true,
      transition: get_x.Transition.cupertino,
      fullscreenDialog: false,
      maintainState: true,
      opaque: true,
      binding: null,
      bindings: [],
      middlewares: [],
    ),
  ];
}
