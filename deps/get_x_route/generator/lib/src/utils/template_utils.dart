import 'package:get_x_route_generator/src/models/config_model.dart';
import 'package:get_x_route_generator/src/templates/get_pages_template.dart';
import 'package:get_x_route_generator/src/templates/get_page_template.dart';

import 'package:get_x_route_generator/src/utils/import_utils.dart';
import 'package:get_x_route_generator/src/utils/cache_utils.dart';

///
abstract class TemplateUtils {
  /// 创建模板
  static String buildGetPagesTemplate(List<String> caches) {
    // 依赖
    final List<String> imports = [];
    // 依赖别名
    final List<String> importsNames = [];
    // 路由
    final List<String> routes = [];
    final ImportHelper importHelper = ImportHelper();
    int importCounts = 1;
    for (final String cache in caches) {
      // 解析缓存的json生成配置
      final List<GetXRouteConfigModel> allConf = CacheUtils.decode(cache);
      for (final conf in allConf) {
        // 路径
        String path = conf.path;
        var importItem = importHelper.addPath(path);
        if (!imports.contains(importItem.toString())) {
          imports.add(importItem.toString());
          importsNames.add("module_$importCounts");
          importCounts++;
        }
        if (conf.binding != null) {
          path = conf.binding.path;
          importItem = importHelper.addPath(path);
          if (!imports.contains(importItem.toString())) {
            imports.add(importItem.toString());
            importsNames.add("module_$importCounts");
            importCounts++;
          }
        }
        if (conf.bindings != null && conf.bindings.isNotEmpty) {
          for (final binding in conf.bindings) {
            path = binding.path;
            importItem = importHelper.addPath(path);
            if (!imports.contains(importItem.toString())) {
              imports.add(importItem.toString());
              importsNames.add("module_$importCounts");
              importCounts++;
            }
          }
        }
        if (conf.middlewares != null && conf.middlewares.isNotEmpty) {
          for (final binding in conf.middlewares) {
            path = binding.path;
            importItem = importHelper.addPath(path);
            if (!imports.contains(importItem.toString())) {
              imports.add(importItem.toString());
              importsNames.add("module_$importCounts");
              importCounts++;
            }
          }
        }
        routes.add(buildGetPageTemplate(conf, imports, importsNames));
      }
    }

    final importsString = StringBuffer();
    for (var i = 0; i < imports.length; i++) {
      importsString.writeln("${imports[i]} as ${importsNames[i]};");
    }

    return getPagesTemplate
        .replaceAll("{{{imports}}}", importsString.toString())
        .replaceAll("{{{routes}}}", routes.join("\n"));
  }

  ///
  static String buildGetPageTemplate(
    GetXRouteConfigModel config,
    List<String> imports,
    List<String> importsNames,
  ) {
    final ImportHelper importHelper = ImportHelper();
    final pageImport = importHelper.addPath(config.path);
    final int pageImportNameIndex = imports.indexOf(pageImport.toString());
    final pageString = pageImportNameIndex >= 0
        ? "${importsNames[pageImportNameIndex]}.${config.page}"
        : config.page;

    final bindingString = applyImportString(
          config.binding,
          imports,
          importsNames,
        ) ??
        "null";

    final List<String> bindings = [];
    if (config.bindings != null && config.bindings.isNotEmpty) {
      for (final binding in config.bindings) {
        final bindingsItemString = applyImportString(
          binding,
          imports,
          importsNames,
          lastString: ",",
        );
        if (bindingsItemString != null) {
          bindings.add(bindingsItemString);
        }
      }
    }

    final List<String> middlewares = [];
    if (config.middlewares != null && config.middlewares.isNotEmpty) {
      for (final binding in config.middlewares) {
        final middlewaresItemString = applyImportString(
          binding,
          imports,
          importsNames,
          lastString: ",",
        );
        if (middlewaresItemString != null) {
          middlewares.add(middlewaresItemString);
        }
      }
    }

    return getPageTemplate
        .replaceAll("{{{name}}}", config.name)
        .replaceAll("{{{page}}}", pageString)
        .replaceAll("{{{popGesture}}}", config.popGesture.toString())
        .replaceAll("{{{transition}}}", config.transition)
        .replaceAll("{{{maintainState}}}", config.maintainState.toString())
        .replaceAll("{{{opaque}}}", config.opaque.toString())
        .replaceAll(
            "{{{fullscreenDialog}}}", config.fullscreenDialog.toString())
        .replaceAll("{{{binding}}}", bindingString)
        .replaceAll("{{{bindings}}}",
            bindings.isNotEmpty ? "[\n${bindings.join("\n")}]" : "[]")
        .replaceAll("{{{middlewares}}}",
            middlewares.isNotEmpty ? "[\n${middlewares.join("\n")}]" : "[]");
  }

  ///
  static String applyImportString(
    GetXRouteConfigClassModel binding,
    List<String> imports,
    List<String> importsNames, {
    String lastString,
  }) {
    String bindingString;
    if (binding?.className != null) {
      bindingString = "${binding.className}()${lastString ?? ""}";
      final ImportHelper importHelper = ImportHelper();
      final bindingImport = importHelper.addPath(binding.path);
      final int importNameIndex = imports.indexOf(bindingImport.toString());
      if (importNameIndex >= 0) {
        bindingString = "${importsNames[importNameIndex]}.$bindingString";
      }
    }
    return bindingString;
  }
}
