library get_x_route_builder;

import 'src/arg/args.dart';
import 'src/package_graph.dart';
import 'src/route_generator.dart';
export 'src/route_generator.dart';

/// 解析注解包
void generate(List<PackageNode> annotationPackages) {
  RouteGenerator? root;
  final List<RouteGenerator> nodes = <RouteGenerator>[];
  for (final PackageNode annotationPackage in annotationPackages) {
    final RouteGenerator routeGenerator = RouteGenerator(
      annotationPackage,
      annotationPackage.isRoot && !Args().isPackage,
    );
    if (routeGenerator.isRoot) {
      // 本地项目根节点
      root = routeGenerator;
    } else {
      // 非本地项目根节点（一般为第三方包），获取目录并扫描，添加到节点列表，以待统一处理
      routeGenerator.getLib();
      routeGenerator.scanLib();
      if (routeGenerator.hasAnnotationRoute) {
        //final io.File file =
        routeGenerator.generateFile();
        //formatFile(file);
        nodes.add(routeGenerator);
      }
    }
  }
  // 节点列表排序
  nodes.sort(
    (RouteGenerator a, RouteGenerator b) =>
        a.packageNode.name!.compareTo(b.packageNode.name!),
  );
  // 本地项目根节点，获取目录并扫描，并统一处理节点列表
  root?.getLib();
  root?.scanLib(Args().outputPath);
  root?.generateFile(nodes: nodes);
}
