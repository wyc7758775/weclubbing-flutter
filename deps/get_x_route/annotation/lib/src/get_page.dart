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

  /// 全屏
  final bool fullscreenDialog;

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

  //  RouteSettings settings;
  //  List<GetPage> children;

  /// 中间件
  final List<Type>? middlewares;

  ///
  const GetXRouteGetPage({
    required this.name,
    this.popGesture = true,
    // this.parameter,
    // this.title,
    this.transition = 'cupertino',
    // this.curve,
    // this.alignment,

    this.fullscreenDialog = false,
    this.maintainState = true,
    this.opaque = true,
    this.binding,
    this.bindings,
    // this.customTransition,
    // this.transitionDuration,
    // this.settings,
    // this.children,
    this.middlewares,
  });
}
