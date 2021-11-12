import 'dart:io';

import 'package:analyzer/dart/analysis/features.dart';
import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';

// ignore: implementation_imports
import 'package:analyzer/src/dart/ast/ast.dart';
import 'package:collection/collection.dart' show IterableExtension;
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:path/path.dart' as p;

import 'arg/args.dart';
import 'file_info.dart';
import 'package_graph.dart';
import 'route_info.dart';
import 'routes_file_generator.dart';
import 'template.dart';
import 'utils/convert.dart';
import 'utils/format.dart';

/// 路由解析器
class RouteGenerator {
  /// 构造
  RouteGenerator(this.packageNode, this.isRoot);

  /// 文件信息列表
  List<FileInfo> get fileInfoList => _fileInfoList;
  final List<FileInfo> _fileInfoList = <FileInfo>[];

  /// 目录
  Directory? _lib;

  /// 包节点
  final PackageNode packageNode;

  /// 是否根节点
  final bool isRoot;

  /// 是否含有注解路由
  bool get hasAnnotationRoute => _lib != null && _fileInfoList.isNotEmpty;

  /// 引入字符串
  String get packageImport =>
      "import 'package:${packageNode.name}/${packageNode.name}_route.dart';";

  /// 所有引入
  String get imports {
    if (_fileInfoList.isNotEmpty) {
      final StringBuffer sb = StringBuffer();

      _fileInfoList
          .sort((FileInfo a, FileInfo b) => a.export!.compareTo(b.export!));
      List<String> classNames = <String>[];
      int pageCount = 0;
      for (final FileInfo info in _fileInfoList) {
        if (isRoot) {
          classNames = <String>[];
        }
        String import = isRoot
            ? "import '${info.export}'"
            : packageImport.replaceRange(packageImport.length - 1, null, '');
        for (final RouteInfo route in info.routes) {
          if (route.prefix != null) {
            sb.write('$import as ${route.prefix};\n');
            classNames.add(route.className);
          }
          pageCount++;
        }

        if (isRoot) {
          if (classNames.length != info.routes.length || classNames.isEmpty) {
            if (classNames.isNotEmpty) {
              import += ' hide ';
              import += classNames.join(',');
            }
            sb.write('$import;\n');
          }
        }
      }
      if (!isRoot) {
        String import =
            packageImport.replaceRange(packageImport.length - 1, null, '');
        if (classNames.length != pageCount || classNames.isEmpty) {
          if (classNames.isNotEmpty) {
            import += ' hide ';
            import += classNames.join(',');
          }
          sb.write('$import;\n');
        }
      }
      return sb.toString();
    }
    return '';
  }

  /// 所有导出
  String get export {
    if (_fileInfoList.isNotEmpty) {
      assert(!isRoot);
      final StringBuffer sb = StringBuffer();

      sb.write('library ${packageNode.name}_route;\n');

      _fileInfoList
          .sort((FileInfo a, FileInfo b) => a.export!.compareTo(b.export!));

      for (final FileInfo info in _fileInfoList) {
        sb.write("export '${info.export}';\n");
      }
      return sb.toString();
    }
    return '';
  }

  /// 扫描目录
  void scanLib([String? output]) {
    if (_lib != null) {
      print('');
      print('Scanning package : ${packageNode.name}');
      int pageIndex = 1;
      final pageMaps = <String, String>{};
      for (final FileSystemEntity item in _lib!.listSync(recursive: true)) {
        final FileStat file = item.statSync();
        if (file.type == FileSystemEntityType.file &&
            item.path.endsWith('.dart')) {
          late CompilationUnit astRoot;
          try{

            astRoot = parseFile(
              path: item.path,
              // ignore: deprecated_member_use
              featureSet: FeatureSet.fromEnableFlags(<String>[]),
            ).unit;
          }catch (e,t){
            print('parseFile Error: ${item.path}');
            print('parseFile Error: $e');
            print('parseFile Error: $t');
            continue;
          }
          FileInfo? fileInfo;
          for (final CompilationUnitMember declaration
              in astRoot.declarations) {
            for (final Annotation metadata in declaration.metadata) {
              if (metadata is AnnotationImpl &&
                  metadata.name.name == typeOf<GetXRouteGetPage>().toString() &&
                  metadata.parent is ClassDeclarationImpl) {
                final ClassDeclarationImpl parent =
                    metadata.parent as ClassDeclarationImpl;

                final String className = parent.name.name;

                final String routePath =
                    '${p.relative(item.path, from: packageNode.path)} ------ class : $className';
                print('Found annotation route : $routePath');

                final List<String> relativeParts = <String>[
                  packageNode.path,
                  'lib'
                ];
                if (output != null) {
                  relativeParts.add(output);
                }

                fileInfo ??= FileInfo(
                  export: p
                      .relative(item.path, from: p.joinAll(relativeParts))
                      .replaceAll('\\', '/'),
                  packageName: packageNode.name,
                );

                final NodeList<Expression>? parameters =
                    metadata.arguments?.arguments;
                if (parameters == null) {
                  continue;
                }

                String? name;
                String popGesture = 'true';
                String transition = 'cupertino';
                String fullscreenDialog = 'false';
                String maintainState = 'true';
                String opaque = 'true';
                String? binding;
                List<String> bindings = [];
                List<String> middlewares = [];
                String prefix = pageMaps[item.path] ?? 'p${pageIndex++}';

                pageMaps[item.path] = prefix;

                for (final Expression item in parameters) {
                  if (item is NamedExpressionImpl) {
                    String source;
                    source = item.expression.toSource();
                    if (source == 'null') {
                      continue;
                    }
                    final String key = item.name.toSource();
                    switch (key) {
                      case 'name:':
                        name = toT<String>(
                          item.expression,
                          identifierPrefix: prefix,
                        );
                        break;
                      case 'popGesture:':
                        popGesture = toT<String>(
                              item.expression,
                              identifierPrefix: prefix,
                            ) ??
                            'true';
                        break;
                      case 'transition:':
                        transition = toT<String>(
                              item.expression,
                              identifierPrefix: prefix,
                            ) ??
                            'cupertino';
                        break;
                      case 'fullscreenDialog:':
                        fullscreenDialog = toT<String>(
                              item.expression,
                              identifierPrefix: prefix,
                            ) ??
                            'false';
                        break;
                      case 'maintainState:':
                        maintainState = toT<String>(
                              item.expression,
                              identifierPrefix: prefix,
                            ) ??
                            'true';
                        break;
                      case 'opaque:':
                        opaque = toT<String>(
                              item.expression,
                              identifierPrefix: prefix,
                            ) ??
                            'true';
                        break;
                      case 'binding:':
                        binding = toT<String>(
                          item.expression,
                          identifierPrefix: prefix,
                        );
                        break;
                      case 'bindings:':
                        bindings.addAll(toT<List<String>>(
                              item.expression,
                              identifierPrefix: prefix,
                            ) ??
                            []);
                        break;
                      case 'middlewares:':
                        middlewares.addAll(toT<List<String>>(
                              item.expression,
                              identifierPrefix: prefix,
                            ) ??
                            []);
                        break;
                    }
                  }
                }
                if (name != null) {
                  final RouteInfo routeInfo = RouteInfo(
                    node: this,
                    className: className,
                    name: name,
                    popGesture: popGesture,
                    transition: transition,
                    fullscreenDialog: fullscreenDialog,
                    maintainState: maintainState,
                    opaque: opaque,
                    binding: binding,
                    bindings: bindings,
                    middlewares: middlewares,
                    routePath: routePath,
                    prefix: prefix,
                  );
                  fileInfo.routes.add(routeInfo);
                }
              }
            }
          }
          if (fileInfo != null) {
            _fileInfoList.add(fileInfo);
          }
        }
      }
    }
  }

  /// 获取目录
  void getLib() {
    final Directory lib = Directory(p.join(packageNode.path, 'lib'));
    if (lib.existsSync()) {
      _lib = lib;
    }
  }

  /// 解析文件
  void generateFile({List<RouteGenerator>? nodes}) {
    const String name = 'routes.dart';
    String routePath;
    if (isRoot && Args().outputPath != null) {
      routePath = p.join(_lib!.path, Args().outputPath, name);
    } else {
      routePath = p.join(_lib!.path, name);
    }

    final File file = File(routePath);
    if (file.existsSync()) {
      file.deleteSync();
    }
    if (isRoot && _fileInfoList.isEmpty && (nodes?.isEmpty ?? true)) {
      return;
    }

    final StringBuffer sb = StringBuffer();

    final Set<String> imports = <String>{};

    if (!isRoot) {
      /// Export
      sb.write(export);
    }

    /// Create route generator
    if (isRoot) {
      imports.add('import \'package:flutter/widgets.dart\';');
      imports.add('import \'package:get/get.dart\' as get_x;');
      imports.add(
          'import \'package:get_x_route_annotation/get_x_route_annotation.dart\';');

      final List<RouteInfo> routes = _fileInfoList
          .map((FileInfo it) => it.routes)
          .expand((List<RouteInfo> it) => it)
          .toList();

      if (nodes != null && nodes.isNotEmpty) {
        routes.addAll(
          nodes
              .map((RouteGenerator it) => it.fileInfoList)
              .expand((List<FileInfo> it) => it)
              .map((FileInfo it) => it.routes)
              .expand((List<RouteInfo> it) => it),
        );
      }
      routes.sort(
        (RouteInfo a, RouteInfo b) => a.name.compareTo(b.name),
      );

      final Map<String, List<RouteInfo>> conflictClassNames =
          routes.groupListsBy((RouteInfo element) => element.className);

      for (final String key in conflictClassNames.keys) {
        final List<RouteInfo>? routes = conflictClassNames[key];
        // ClassName is conflict
        if (routes != null && routes.length > 1) {
          for (final RouteInfo route in routes) {
            route.prefix ??= route.className.toLowerCase() + route.name.md5;
          }
        }
      }

      /// Nodes import
      ///
      if (nodes != null && nodes.isNotEmpty) {
        for (final RouteGenerator node in nodes) {
          // add root imports
          imports.addAll(node.imports.split('\n'));
        }
      }

      // add root imports
      imports.addAll(this.imports.split('\n'));

      writeImports(imports, sb);

      sb.write(rootTemplate);

      RoutesFileGenerator(
        routes: routes,
        lib: _lib,
        packageNode: packageNode,
      ).generateRoutesFile();
    }

    if (sb.isNotEmpty) {
      file.createSync(recursive: true);
      file.writeAsStringSync(formatDart(fileHeader + sb.toString()));
      print('Generate : ${p.relative(file.path, from: packageNode.path)}');
    }
  }
}
