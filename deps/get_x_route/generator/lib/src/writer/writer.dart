import 'package:analyzer/dart/element/element.dart';
import 'package:build/build.dart';
import 'package:glob/glob.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:source_gen/source_gen.dart';

import 'package:get_x_route_generator/src/utils/template_utils.dart';

///
class GetXRouteWriter extends GeneratorForAnnotation<BaseGetPages> {
  @override
  dynamic generateForAnnotatedElement(
    Element element,
    ConstantReader annotation,
    BuildStep buildStep,
  ) async {
    final List<String> caches = [];
    final assetIds = await buildStep
        .findAssets(Glob("**/*.get_x_route_cache.json"))
        .toList();

    for (final assetId in assetIds) {
      caches.add((await buildStep.readAsString(assetId)).trim());
    }

    return TemplateUtils.buildGetPagesTemplate(caches);
  }
}
