// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// Generator: GetXRouteWriter
// **************************************************************************

import 'package:get/get.dart' as get_x;
import 'package:weclubbing/routes/design_widget_example/pages/button_example.dart';
import 'package:weclubbing/routes/design_widget_example/pages/design_widget_example.dart';
import 'package:weclubbing/routes/design_widget_example/pages/text_view_example.dart';
import 'package:weclubbing/routes/design_widget_example/pages/touchable_example.dart';
import 'package:weclubbing/routes/design_widget_example/pages/view_example.dart';
import 'package:weclubbing/routes/home/bindings/home_binding.dart';
import 'package:weclubbing/routes/home/pages/home_page.dart';
import 'package:weclubbing/routes/sign/bindings/sign_binding.dart';
import 'package:weclubbing/routes/sign/pages/sign_in.dart';
import 'package:weclubbing/routes/user/bindings/user_binding.dart';
import 'package:weclubbing/routes/user/pages/user_page.dart';

class GetXRoutePages {
  final pages = [
    // GetPage(
    //   name: 'Any',
    //   page: () => Any(),
    //   ...,
    // ),
    get_x.GetPage(
      name: '/',
      page: () => HomePage(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: HomeBinding(),
      bindings: null,
    ),

    get_x.GetPage(
      name: '/designWidgetExample',
      page: () => DesignWidgetExample(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: null,
      bindings: null,
    ),

    get_x.GetPage(
      name: '/user',
      page: () => UserPage(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: UserBinding(),
      bindings: null,
    ),

    get_x.GetPage(
      name: '/signIn',
      page: () => SignInPage(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: SignBinding(),
      bindings: null,
    ),

    get_x.GetPage(
      name: '/designWidgetButtonExample',
      page: () => ButtonExample(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: null,
      bindings: null,
    ),

    get_x.GetPage(
      name: '/designWidgetViewExample',
      page: () => ViewExample(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: null,
      bindings: null,
    ),

    get_x.GetPage(
      name: '/designWidgetTextViewExample',
      page: () => TextViewExample(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: null,
      bindings: null,
    ),

    get_x.GetPage(
      name: '/designWidgetTouchableExample',
      page: () => TouchableExample(),
      popGesture: null,
      transition: get_x.Transition.cupertino,
      maintainState: true,
      opaque: true,
      fullscreenDialog: false,
      binding: null,
      bindings: null,
    ),
  ];
}
