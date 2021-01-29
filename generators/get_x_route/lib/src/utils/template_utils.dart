import 'package:get_x_route/src/models/config_model.dart';
import 'package:get_x_route/src/templates/get_pages_template.dart';
import 'package:get_x_route/src/templates/get_page_template.dart';

import 'package:get_x_route/src/utils/import_utils.dart';
import 'package:get_x_route/src/utils/cache_utils.dart';

abstract class TemplateUtils {
  static String buildGetPagesTemplate(List<String> caches) {
    final List<String> importTemplates = [];
    final List<String> routeTemplates = [];
    final ImportHelper importHelper = ImportHelper();
    for (final String cache in caches) {
      final List<GetXRouteConfigModel> allConf = CacheUtils.decode(cache);
      for (final conf in allConf) {
        String path = conf.path;
        var pathImport = importHelper.addPath(path);
        if (!importTemplates.contains(pathImport.toString())) {
          importTemplates.add(pathImport.toString());
        }
        if (conf.binding != null) {
          path = conf.binding.path;
          pathImport = importHelper.addPath(path);
          if (!importTemplates.contains(pathImport.toString())) {
            importTemplates.add(pathImport.toString());
          }
        }
        if (conf.bindings != null && conf.bindings.isNotEmpty) {
          for (final binding in conf.bindings) {
            path = binding.path;
            pathImport = importHelper.addPath(path);
            if (!importTemplates.contains(pathImport.toString())) {
              importTemplates.add(pathImport.toString());
            }
          }
        }
        routeTemplates.add(buildGetPageTemplate(conf));
      }
    }
    importTemplates.sort();
    return getPagesTemplate
        .replaceAll("{{{imports}}}", importTemplates.join("\n"))
        .replaceAll("{{{routes}}}", routeTemplates.join("\n"));
  }

  static String buildGetPageTemplate(GetXRouteConfigModel config) {
    final List<String> bindings = [];

    if (config.bindings != null && config.bindings.isNotEmpty) {
      for (final binding in config.bindings) {
        bindings.add("${binding.className}(),");
      }
    }

    return getPageTemplate
        .replaceAll("{{{name}}}", config.name)
        .replaceAll("{{{page}}}", config.page)
        .replaceAll("{{{popGesture}}}", config.popGesture.toString())
        .replaceAll("{{{transition}}}", config.transition)
        .replaceAll("{{{maintainState}}}", config.maintainState.toString())
        .replaceAll("{{{opaque}}}", config.opaque.toString())
        .replaceAll(
            "{{{fullscreenDialog}}}", config.fullscreenDialog.toString())
        .replaceAll(
            "{{{binding}}}",
            config.binding?.className != null
                ? "${config.binding.className}()"
                : "null")
        .replaceAll("{{{bindings}}}",
            bindings.isNotEmpty ? "[\n${bindings.join("\n")}]" : "null");
  }
}
