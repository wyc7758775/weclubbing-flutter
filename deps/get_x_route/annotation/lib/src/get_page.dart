// import 'package:get/get.dart';
// import 'package:get/get_navigation/src/routes/get_route.dart';

// import 'package:get_x_route/src/utils/get_x_utils.dart';

import 'base_annotation.dart';

/// getX GetPage
class GetXRouteGetPage extends BaseGetPage {
  /// 名称
  final String name;

  /// 返回手势
  final bool popGesture;

  /// 参数
  // final Map<String, String> parameter;

  /// 标题
  // final String title;

  /// 动画
  final String transition;

  //  Curve curve;
  //  Alignment alignment;

  /// 保持状态
  final bool maintainState;

  /// 不透明
  final bool opaque;

  /// 绑定类
  final Type? binding;

  /// 绑定类集合
  final List<Type>? bindings;

  //  CustomTransition customTransition;
  //  Duration transitionDuration;

  /// 全屏
  final bool fullscreenDialog;

  //  RouteSettings settings;
  //  List<GetPage> children;
  //  List<GetMiddleware> middlewares;

  const GetXRouteGetPage({
    required this.name,
    this.popGesture = true,
    // this.parameter,
    // this.title,
    this.transition = 'cupertino',
    // this.curve,
    // this.alignment,

    this.maintainState = true,
    this.opaque = true,
    this.binding,
    this.bindings,
    // this.customTransition,
    // this.transitionDuration,
    this.fullscreenDialog = false,
    // this.settings,
    // this.children,
    // this.middlewares,
  });
}
