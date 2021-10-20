import 'package:get_x_route_builder/get_x_route_builder.dart';
import 'package:get_x_route_builder/src/arg/arg_parser.dart';
import 'package:get_x_route_builder/src/arg/args.dart';
import 'package:get_x_route_builder/src/package_graph.dart';
import 'package:io/ansi.dart';

/// 主入口
void main(List<String> arguments) {
  // 命令参数
  arguments = arguments.toList();

  // 解析参数
  parseArgs(arguments);

  // 参数有效性判断
  if (Args().help.value!) {
    print(green.wrap(parser.usage));
    return;
  }

  // 开始时间
  final DateTime before = DateTime.now();

  print(green.wrap('\nget_x_route ------ Start'));

  // 获取依赖包图
  final PackageGraph packageGraph = PackageGraph.forPath(Args().path.value!);

  // 筛选引用 get_x_route_annotation 包的其它包
  final List<PackageNode> annotationPackages =
      packageGraph.allPackages.values.where(
    (PackageNode x) {
      return x.dependencies.firstWhere(
            (PackageNode? dep) => dep?.name == 'get_x_route_annotation',
            orElse: () => null,
          ) !=
          null;
    },
  ).toList();

  // 若本地项目未添加，添加本地项目
  final bool isRootAnnotationRouteEnabled =
      annotationPackages.contains(packageGraph.root);
  if (!isRootAnnotationRouteEnabled) {
    annotationPackages.add(packageGraph.root);
  }

  // 开始解析，解析范围为，本地及引入了 get_x_route_annotation 包的其它包
  generate(annotationPackages);

  // 结束时间
  final Duration diff = DateTime.now().difference(before);

  print(green.wrap('\nget_x_route ------ End [$diff]'));
}
