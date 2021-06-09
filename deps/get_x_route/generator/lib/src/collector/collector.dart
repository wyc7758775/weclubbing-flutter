import 'dart:async';

import 'package:analyzer/dart/element/element.dart';
import 'package:analyzer/dart/element/type.dart';
import 'package:build/build.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:source_gen/source_gen.dart';

import 'package:get_x_route_generator/src/models/config_model.dart';
import 'package:get_x_route_generator/src/utils/cache_utils.dart';
import 'package:get_x_route_generator/src/utils/get_x_utils.dart';

///
const TypeChecker typeChecker = TypeChecker.fromRuntime(BaseGetPage);

/// GetXRouteGetPage 注解收集器
class GetXRouteCollector extends Generator {
  ///
  GetXRouteCollector();

  @override
  FutureOr<String> generate(LibraryReader library, BuildStep buildStep) async {
    final allConfInStep = <GetXRouteConfigModel>[];
    for (final annotatedElement in library.annotatedWith(typeChecker)) {
      if (annotatedElement.element != null &&
          annotatedElement.annotation != null) {
        final value = resolver(
            annotatedElement.element, annotatedElement.annotation, buildStep);
        if (value != null) {
          allConfInStep.add(value);
        }
      }
    }

    return allConfInStep.isNotEmpty ? CacheUtils.encode(allConfInStep) : null;
  }

  ///
  GetXRouteConfigModel resolver(
    Element element,
    ConstantReader annotation,
    BuildStep buildStep,
  ) {
    final String path = assetToPackageUrl(buildStep.inputId.uri).toString();

    final ConstantReader nameConstantReader = annotation.peek("name");

    /// 有效判断
    if (element.name == null ||
        !nameConstantReader.isString ||
        nameConstantReader.stringValue == null) {
      return null;
    }

    /// 初始化配置，路径(path)，路由(name)，类(page)
    final GetXRouteConfigModel config = GetXRouteConfigModel(
      path,
      nameConstantReader.stringValue,
      element.name,
    );

    /// 配置是否开启返回手势(popGesture)
    config.popGesture = annotation.peek("popGesture")?.boolValue ?? true;

    /// 配置动画(transition)
    final ConstantReader transitionConstantReader =
        annotation.peek("transition");
    config.transition =
        transitions.contains(transitionConstantReader.stringValue)
            ? transitionConstantReader.stringValue
            : defaultTransition;

    /// 配置是否保持状态(maintainState)
    config.maintainState = annotation.peek("maintainState")?.boolValue ?? true;

    /// 配置是否不透明(opaque)
    config.opaque = annotation.peek("opaque")?.boolValue ?? true;

    /// 配置绑定类(binding)
    config.binding = resolveBinding(annotation.peek('binding')?.typeValue);

    /// 配置绑定类集合(bindings)
    final bindings = annotation.peek("bindings")?.listValue ?? [];
    if (bindings.isNotEmpty) {
      for (final obj in bindings) {
        config.bindings ??= [];
        final bindingsItem = resolveBinding(obj.toTypeValue());
        if (bindingsItem != null) {
          config.bindings.add(bindingsItem);
        }
      }
    }

    /// 配置中间件集合(middlewares)
    final middlewares = annotation.peek("middlewares")?.listValue ?? [];
    if (middlewares.isNotEmpty) {
      for (final obj in middlewares) {
        config.middlewares ??= [];
        final middlewaresItem = resolveBinding(obj.toTypeValue());
        if (middlewaresItem != null) {
          config.middlewares.add(middlewaresItem);
        }
      }
    }

    /// 配置全屏(fullscreenDialog)
    config.fullscreenDialog =
        annotation.peek("fullscreenDialog")?.boolValue ?? false;

    return config;
  }

  ///
  GetXRouteConfigClassModel resolveBinding(DartType type) {
    if (type?.element?.name != null && type?.element?.source?.uri != null) {
      return GetXRouteConfigClassModel(
        type.element.source.uri.toString(),
        type.element.name.toString(),
      );
    }
    return null;
  }

  ///
  Uri assetToPackageUrl(Uri url) => url.pathSegments.isNotEmpty &&
          url.pathSegments[1] == 'lib'
      ? url.replace(
          scheme: 'package',
          pathSegments: [url.pathSegments.first, ...url.pathSegments.skip(2)])
      : url;
}

// class GetXRouteCollector extends GeneratorForAnnotation<BaseGetPage> {
/// 生成
//   @override
//   Future<String> generateForAnnotatedElement(
//     Element element,
//     ConstantReader annotation,
//     BuildStep buildStep,
//   ) async {
//     final String path = assetToPackageUrl(buildStep.inputId.uri).toString();
//
//     final ConstantReader nameConstantReader = annotation.peek("name");
//
//     /// 有效判断
//     if (path == null ||
//         element.name == null ||
//         !nameConstantReader.isString ||
//         nameConstantReader.stringValue == null) {
//       return null;
//     }
//
//     /// 初始化配置，路径，路由，类
//     final GetXRouteConfigModel config = GetXRouteConfigModel(
//       path,
//       nameConstantReader.stringValue,
//       element.name,
//     );
//
//     /// 配置动画
//     final ConstantReader transitionConstantReader =
//         annotation.peek("transition");
//     if (transitionConstantReader.isString) {
//       config.transition =
//           transitions.contains(transitionConstantReader.stringValue)
//               ? transitionConstantReader.stringValue
//               : defaultTransition;
//     }
//
//     return CacheUtils.encode(config);
//   }
// }
