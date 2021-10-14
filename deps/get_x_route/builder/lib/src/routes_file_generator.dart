/*
 * @Author: zmtzawqlp
 * @Date: 2020-11-08 16:22:44
 * @Last Modified by: zmtzawqlp
 * @Last Modified time: 2020-11-08 16:54:21
 */

import 'dart:io';
import 'package:get_x_route_builder/src/arg/args.dart';
import 'package:path/path.dart' as p;
import 'package_graph.dart';
import 'route_info.dart';
import 'template.dart';
import 'utils/format.dart';

///
class RoutesFileGenerator {
  ///
  RoutesFileGenerator({
    this.routes,
    this.lib,
    this.packageNode,
  });

  ///
  final List<RouteInfo>? routes;

  ///
  final Directory? lib;

  ///
  final PackageNode? packageNode;

  ///
  void generateRoutesFile() {
    final String? routesFileOutputPath = Args().routesFileOutputPath;
    final StringBuffer sb = StringBuffer();
    const String name = 'routes.get_x_route.dart';
    String routePath;

    if (routesFileOutputPath != null) {
      routePath = p.join(lib!.path, routesFileOutputPath, name);
    } else {
      routePath = p.join(lib!.path, name);
    }

    final File file = File(routePath);
    if (file.existsSync()) {
      file.deleteSync();
    }

    sb.write(fileHeader);

    final List<String> pages = [];
    for (final RouteInfo it in routes!) {
      pages.add(it.getRoutePages());
    }
    sb.write(pagesTemplate.replaceAll('{pages}', pages.join('')));

    file.createSync(recursive: true);
    file.writeAsStringSync(formatDart(sb.toString()));
    print('Generate : ${p.relative(file.path, from: packageNode!.path)}');
  }
}
