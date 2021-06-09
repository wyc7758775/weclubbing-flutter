// import 'package:get/get.dart';
// import 'package:get/get_navigation/src/routes/get_route.dart';

/// 配置
class GetXRouteConfigModel {
  /// 路径
  final String path;

  /// 名称
  final String name;

  /// 类
  final String page;

  /// 返回手势
  bool popGesture;

  /// 参数
  // Map<String, String> parameter;

  /// 标题
  // String title;

  /// 动画
  String transition;

  //  Curve curve;
  //  Alignment alignment;

  /// 全屏
  bool fullscreenDialog;

  /// 保持状态
  bool maintainState;

  /// 不透明
  bool opaque;

  //  Bindings binding;
  //  List<Bindings> bindings;
  //  CustomTransition customTransition;
  //  Duration transitionDuration;

  //  RouteSettings settings;
  //  List<GetPage> children;
  //  List<GetMiddleware> middlewares;

  ///
  GetXRouteConfigClassModel binding;

  ///
  List<GetXRouteConfigClassModel> bindings;

  ///
  List<GetXRouteConfigClassModel> middlewares;

  ///
  GetXRouteConfigModel(
    this.path,
    this.name,
    this.page, {
    this.popGesture = true,
    // this.parameter,
    // this.title,
    this.transition,
    // this.curve,
    // this.alignment,

    this.fullscreenDialog = false,
    this.maintainState = true,
    this.opaque = true,

    // this.binding,
    // this.bindings,
    // this.customTransition,
    // this.transitionDuration,
    // this.settings,
    // this.children,
    // this.middlewares,

    this.binding,
    this.bindings,
    this.middlewares,
  });

  /// 序列化
  factory GetXRouteConfigModel.fromJson(Map<String, dynamic> json) {
    final binding = json['binding'] == null
        ? null
        : GetXRouteConfigClassModel.fromJson(
            json['binding'] as Map<String, dynamic>);
    final bindings = <GetXRouteConfigClassModel>[];
    final List jsonBindings = json['bindings'] as List;
    if (jsonBindings != null && jsonBindings.isNotEmpty) {
      for (final v in jsonBindings) {
        if (v != null) {
          bindings.add(
            GetXRouteConfigClassModel.fromJson(v as Map<String, dynamic>),
          );
        }
      }
    }
    final middlewares = <GetXRouteConfigClassModel>[];
    final List jsonMiddlewares = json['middlewares'] as List;
    if (jsonMiddlewares != null && jsonMiddlewares.isNotEmpty) {
      for (final v in jsonMiddlewares) {
        if (v != null) {
          middlewares.add(
            GetXRouteConfigClassModel.fromJson(v as Map<String, dynamic>),
          );
        }
      }
    }
    return GetXRouteConfigModel(
      json['path'] as String,
      json['name'] as String,
      json['page'] as String,
      // title: json['title'] as String,
      transition: json['transition'] as String,
      maintainState: json['maintainState'] as bool,
      opaque: json['opaque'] as bool,
      fullscreenDialog: json['fullscreenDialog'] as bool,
      binding: binding,
      bindings: bindings.isEmpty ? null : bindings,
      middlewares: middlewares.isEmpty ? null : middlewares,
    );
  }

  /// 序列化
  Map<String, dynamic> toJson() => <String, dynamic>{
        'path': path,
        'name': name,
        'page': page,
        // 'title': title,
        'transition': transition,
        'maintainState': maintainState,
        'opaque': opaque,
        'fullscreenDialog': fullscreenDialog,
        'binding': binding,
        'bindings': bindings,
        'middlewares': middlewares,
      };
}

///
class GetXRouteConfigClassModel {
  ///
  String path;

  ///
  String className;

  ///
  GetXRouteConfigClassModel(this.path, this.className);

  /// 序列化
  factory GetXRouteConfigClassModel.fromJson(Map<String, dynamic> json) {
    return GetXRouteConfigClassModel(
      json['path'] as String,
      json['className'] as String,
    );
  }

  /// 序列化
  Map<String, dynamic> toJson() => <String, dynamic>{
        'path': path,
        'className': className,
      };
}
