import 'package:build/build.dart';
import 'package:source_gen/source_gen.dart';

import 'package:get_x_route_generator/src/collector/collector.dart';
import 'package:get_x_route_generator/src/writer/writer.dart';

/// 收集器构建
Builder collector(BuilderOptions options) => LibraryBuilder(
      GetXRouteCollector(),
      formatOutput: (generated) => generated.replaceAll(RegExp(r'//.*|\s'), ''),
      generatedExtension: '.get_x_route_cache.json',
    );

/// 写入器构建
Builder writer(BuilderOptions options) => LibraryBuilder(
      GetXRouteWriter(),
      generatedExtension: '.get_x_route.dart',
    );

//PostProcessBuilder writer(BuilderOptions options) => RouteWriter();
