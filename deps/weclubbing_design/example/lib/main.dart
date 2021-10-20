import 'package:flutter/material.dart';

import 'package:get/get.dart';

import 'package:weclubbing_design/controllers/theme_controller.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_storage/weclubbing_storage.dart';

import 'router.dart';

Future<void> main() async {
  try {
    await MMKVStorage().initInstance();
  } catch (_) {}

  Get.put<ThemeController>(ThemeController());
  runApp(MyApp());
}

///
class MyApp extends StatefulWidget {
  /// 路由
  final _appRouter = AppRouter();

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DSTheme(
      data: DSThemeData.light(),
      builder: (context, transitionBuilder, navigatorObservers) {
        return GetMaterialApp(
          // 路由
          getPages: widget._appRouter.pages,
          // // 主题模型
          // themeMode:
          //     widget._themeController.themeModel.value.customTheme.themeMode,
          // // 当前主题数据
          // theme:
          //     widget._themeController.themeModel.value.customTheme.themeData,
          // 路由构建
          navigatorObservers: [
            ...navigatorObservers,
          ],
          builder: (BuildContext context, Widget? child) {
            final Widget _child = transitionBuilder(context, child);
            return _child;
          },
        );
      },
    );
  }
}
