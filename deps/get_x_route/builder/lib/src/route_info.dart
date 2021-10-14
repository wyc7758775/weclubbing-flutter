import 'package:get_x_route_builder/src/template.dart';

import 'route_generator.dart';

///
class RouteInfo {
  ///
  RouteInfo({
    required this.node,
    required this.className,
    required this.name,
    this.popGesture = 'true',
    this.transition = 'cupertino',
    this.fullscreenDialog = 'false',
    this.maintainState = 'true',
    this.opaque = 'true',
    this.binding,
    this.bindings,
    this.middlewares,
    this.routePath,
    this.prefix,
  });

  ///
  final RouteGenerator node;

  ///
  final String className;

  ///
  final String name;

  ///
  final String popGesture;

  ///
  final String transition;

  ///
  final String fullscreenDialog;

  ///
  final String maintainState;

  ///
  final String opaque;

  ///
  final String? binding;

  ///
  final List<String>? bindings;

  ///
  final List<String>? middlewares;

  ///
  final String? routePath;

  ///
  String? prefix;

  ///
  String get prefixString => prefix != null ? '$prefix.' : '';

  ///
  String get constructorString => '$prefixString$className()';

  ///
  String getRoutePages() {
    return pageTemplate
        .replaceAll('{name}', name)
        .replaceAll('{pageClass}', constructorString)
        .replaceAll('{popGesture}', popGesture)
        .replaceAll('{transition}', transition)
        .replaceAll('{maintainState}', maintainState)
        .replaceAll('{opaque}', opaque)
        .replaceAll('{fullscreenDialog}', fullscreenDialog)
        .replaceAll('{binding}', binding != null ? '$binding()' : 'null')
        .replaceAll(
            '{bindings}',
            (bindings != null && bindings!.isNotEmpty
                ? bindings!.map((e) => '$e()').join(', ')
                : ''))
        .replaceAll(
            '{middlewares}',
            middlewares != null && middlewares!.isNotEmpty
                ? middlewares!.map((e) => '$e()').join(', ')
                : '');
  }
}
