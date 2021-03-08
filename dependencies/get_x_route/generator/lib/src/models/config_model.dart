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
  String? transition;

  //  Curve curve;
  //  Alignment alignment;

  /// 保持状态
  bool maintainState;

  /// 不透明
  bool opaque;

  //  Bindings binding;
  //  List<Bindings> bindings;
  //  CustomTransition customTransition;
  //  Duration transitionDuration;

  /// 全屏
  bool fullscreenDialog;

  //  RouteSettings settings;
  //  List<GetPage> children;
  //  List<GetMiddleware> middlewares;

  GetXRouteConfigBindingModel? binding;
  List<GetXRouteConfigBindingModel>? bindings;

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

    this.maintainState = true,
    this.opaque = true,

    // this.binding,
    // this.bindings,
    // this.customTransition,
    // this.transitionDuration,
    this.fullscreenDialog = false,
    // this.settings,
    // this.children,
    // this.middlewares,

    this.binding,
    this.bindings,
  });

  /// 序列化
  factory GetXRouteConfigModel.fromJson(Map<String, dynamic> json) {
    final binding = json['binding'] == null
        ? null
        : GetXRouteConfigBindingModel.fromJson(
            json['binding'] as Map<String, dynamic>);
    final bindings = <GetXRouteConfigBindingModel>[];
    final List? jsonBindings = json['bindings'] as List;
    if (jsonBindings != null && jsonBindings.isNotEmpty) {
      for (final v in jsonBindings) {
        if (v != null) {
          bindings.add(
            GetXRouteConfigBindingModel.fromJson(v as Map<String, dynamic>),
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
      };
}

class GetXRouteConfigBindingModel {
  String path;

  String className;

  GetXRouteConfigBindingModel(this.path, this.className);

  /// 序列化
  factory GetXRouteConfigBindingModel.fromJson(Map<String, dynamic> json) {
    return GetXRouteConfigBindingModel(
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
