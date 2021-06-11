import 'package:flutter/material.dart';

import 'theme_config.dart';

/// 根据设计规范，返回主题数据
ThemeData resolveThemeData(
  ThemeConfig theme, {
  Brightness? brightness,
  Brightness? primaryColorBrightness,
  Brightness? accentColorBrightness,
}) {
  // return ThemeData.light();

  ///
  // Color getColor(Set<MaterialState> states) {
  //   const Set<MaterialState> interactiveStates = <MaterialState>{
  //     MaterialState.pressed,
  //     MaterialState.hovered,
  //     MaterialState.focused,
  //   };
  //   if (states.any(interactiveStates.contains)) {
  //     return Colors.blue;
  //   }
  //   return Colors.red;
  // }

  // var textButtonThemeShape = new OutlinedBorder(side: BorderSide.none);

  return ThemeData(
      // // 整体主题亮度
      // brightness: brightness,
      // // 视觉密度（用于指定各种UI组件的紧凑性的密度值）
      // visualDensity: VisualDensity.adaptivePlatformDensity,
      // // 主题样本（单一颜色的十个色度的色块）
      // primarySwatch: hexColor2MaterialColor(color: theme.colors.blue),
      // // 主题色，应用程序主要部分（工具栏，标签栏等）的背景颜色
      // primaryColor: theme.colors.blue,
      // // 主题色亮度,用于确定放置在原色上方的文本和图标的颜色（工具栏文本等）
      // primaryColorBrightness: primaryColorBrightness,
      // // 主题色（浅色）
      // primaryColorLight: theme.colors.blue,
      // // 主题色（深色）
      // primaryColorDark: theme.colors.blue,
      // // 小部件的前景色（旋钮，文本，过度滚动边缘效果等）
      // accentColor: theme.colors.blue,
      // // accentColor的亮度
      // accentColorBrightness: accentColorBrightness,
      // // MaterialType.canvas的默认颜色
      // canvasColor: theme.base.backgroundColor,
      // // 阴影颜色
      // shadowColor: theme.base.shadow.color,
      // // Scaffold的默认背景颜色（应用或应用中页面的背景颜色）
      // scaffoldBackgroundColor: theme.base.backgroundColor,
      // // BottomAppBar的默认颜色
      // bottomAppBarColor: theme.base.backgroundColor,
      // // Card的默认颜色
      // cardColor: theme.base.backgroundColor,
      // // Divider和PopupMenuDivider的颜色，也用于ListTile之间，DataTable中的行之间
      // dividerColor: theme.base.backgroundColor,
      // // 焦点颜色指示组件焦点激活时的颜色，如输入框等
      // focusColor: theme.base.backgroundColor,
      // // 悬停颜色，用于指示悬停在组件上的指针颜色
      // hoverColor: theme.base.backgroundColor,
      // // 高亮颜色，安卓涟漪、墨水飞溅使用的颜色，或用于指示菜单中的项目的突出显示颜色
      // highlightColor: theme.base.backgroundColor,
      // // 墨水飞溅的颜色
      // splashColor: theme.base.activeColor,
      // // 定义由InkWell和InkResponse产生的墨水飞溅的外观
      // // splashFactory: splashFactory,
      // // 选中行的颜色
      // selectedRowColor: theme.colors.blue,
      // // 处于非活动状态（但处于启用状态）的组件颜色（未选中的复选框等）
      // // 通常与accentColor形成对比。另请参见disabledColor
      // unselectedWidgetColor: theme.base.backgroundColor,
      // // 禁用颜色，用于禁用组件颜色（禁用的复选框等）
      // disabledColor: theme.base.backgroundColor,
      // // 按钮颜色（RaisedButton等）
      // buttonColor: theme.colors.blue,
      // // 按钮主题（RaisedButton、FlatButton等）
      // // buttonTheme: buttonTheme,
      // // ToggleButtons主题
      // // toggleButtonsTheme: toggleButtonsTheme,
      // // 选定行时PaginatedDataTable 标题的颜色
      // secondaryHeaderColor: theme.base.backgroundColor,
      // // 文本字段（例如TextField）中文本选择的颜色
      // textSelectionColor: theme.colors.blue,
      // // 文本字段（例如TextField）中光标的颜色
      // cursorColor: theme.colors.blue,
      // // 文本框中文本选择的颜色（TextField）
      // textSelectionHandleColor: theme.colors.blue,
      // // 背景颜色，与primaryColor形成对比的颜色
      // backgroundColor: theme.base.backgroundColor,
      // // 对话框背景颜色（Dialog）
      // dialogBackgroundColor: theme.base.backgroundColor,
      // // 加载指示器的颜色（Indicator）
      // indicatorColor: theme.colors.blue,
      // // 文本或占位符文本的颜色
      // hintColor: theme.colors.blue,
      // // 错误颜色，用于输入验证错误的颜色（TextField）
      // errorColor: theme.colors.orange,
      // // 用于突出显示可切换窗口小部件（例如Switch，Radio和Checkbox）的活动状态的颜色
      // toggleableActiveColor: theme.colors.blue,
      // // 文本字体
      // fontFamily: theme.base.fontFamily,
      // // 文字主题，带有与卡片和画布颜色形成对比的颜色的文本
      // // textTheme: textTheme,
      // // 文字主题，与原色形成对比的文本主题
      // // primaryTextTheme: primaryTextTheme,
      // // 文字主题，与强调色形成对比的文本主题
      // // accentTextTheme: accentTextTheme,
      // // InputDecorator，TextField，TextFormField 的默认InputDecoration值基于此主题
      // // inputDecorationTheme: inputDecorationTheme,
      // // 与卡片和画布颜色形成对比的图标主题
      // // iconTheme: iconTheme,
      // // 与原色形成对比的图标主题
      // // primaryIconTheme: primaryIconTheme,
      // // 与主题色形成对比的图标主题
      // // accentIconTheme: accentIconTheme,
      // // 用于渲染Slider的颜色和形状
      // // sliderTheme: sliderTheme,
      // // 用于渲染TabBar的颜色和形状
      // // tabBarTheme: tabBarTheme,
      // // 自定义Tooltip的视觉属性的主题
      // // tooltipTheme: tooltipTheme,
      // // 用于渲染Card的颜色和样式
      // // cardTheme: cardTheme,
      // // 用于渲染Chip的颜色和样式
      // // chipTheme: chipTheme,
      // // 平台
      // // platform: platform,
      // // 配置组件的命中测试大小
      // // materialTapTargetSize: materialTapTargetSize,
      // // 组件半透明的覆盖颜色，以指示深色主题的高程
      // // applyElevationOverlayColor: theme.base.backgroundColor,
      // // 页面动画主题
      // // pageTransitionsTheme: pageTransitionsTheme,
      // // AppBar主题
      // // appBarTheme: appBarTheme,
      // // BottomAppBar主题
      // // bottomAppBarTheme: bottomAppBarTheme,
      // // 一组十三种颜色，可用于配置大多数组件的颜色属性
      // // colorScheme: colorScheme,
      // // Dialog主题
      // // dialogTheme: dialogTheme,
      // // FloatingActionButton主题
      // // floatingActionButtonTheme: floatingActionButtonTheme,
      // // NavigationRail主题
      // // navigationRailTheme: navigationRailTheme,
      // // 用于配置TextTheme、primaryTextTheme和accentTextTheme的颜色和几何TextTheme值
      // // typography: typography,
      // // Cupertino主题
      // // cupertinoOverrideTheme: cupertinoOverrideTheme,
      // // SnackBar主题
      // // snackBarTheme: snackBarTheme,
      // // BottomSheet主题
      // // bottomSheetTheme: bottomSheetTheme,
      // // PopupMenu主题
      // // popupMenuTheme: popupMenuTheme,
      // // Banner主题
      // // bannerTheme: bannerTheme,
      // // Divider主题
      // // dividerTheme: dividerTheme,
      // // ButtonBar主题
      // // buttonBarTheme: buttonBarTheme,
      // // BottomNavigationBar主题
      // // bottomNavigationBarTheme: bottomNavigationBarTheme,
      // // TimePicker主题
      // // timePickerTheme: timePickerTheme,
      // // TextButton主题
      // textButtonTheme: TextButtonThemeData(
      //   style: ButtonStyle(
      //     // 文本样式
      //     textStyle: MaterialStateProperty.all(theme.textStyles.t7),
      //     // 设置按钮上字体与图标的颜色
      //     // foregroundColor: MaterialStateProperty.all(theme.colors.blue),
      //     // 设置按钮上字体与图标的颜色
      //     foregroundColor: MaterialStateProperty.resolveWith(
      //       (states) {
      //         if (states.contains(MaterialState.hovered) ||
      //             states.contains(MaterialState.focused) ||
      //             states.contains(MaterialState.pressed) ||
      //             states.contains(MaterialState.dragged)) {
      //           // 活动时的颜色
      //           return theme.colors.blue.withOpacity(theme.base.activeOpacity);
      //         } else if (states.contains(MaterialState.disabled)) {
      //           // 禁用时的颜色
      //           return theme.colors.blue.withOpacity(theme.base.disabledOpacity);
      //         }
      //         // 默认颜色
      //         return theme.colors.blue;
      //       },
      //     ),
      //     // 背景颜色
      //     backgroundColor: MaterialStateProperty.all(theme.colors.transparent),
      //     // 设置水波纹颜色
      //     overlayColor: MaterialStateProperty.all(theme.colors.transparent),
      //     // 设置阴影
      //     elevation: MaterialStateProperty.all(0),
      //     // 设置按钮内边距
      //     padding: MaterialStateProperty.all(
      //         EdgeInsets.symmetric(horizontal: theme.base.spaceSm)),
      //     // 设置按钮的大小
      //     minimumSize: MaterialStateProperty.all(
      //         Size(0.0, theme.components.buttonTheme.buttonNormalSizeHeight)),
      //     // 设置边框
      //     side: MaterialStateProperty.all(BorderSide.none),
      //     // 外边框装饰 会覆盖 side 配置的样式
      //     shape: MaterialStateProperty.all(const StadiumBorder()),
      //     // 动画时间
      //     animationDuration: Duration.zero,
      //   ),
      // ),
      // // ElevatedButton主题
      // elevatedButtonTheme:
      //     ElevatedButtonThemeData(style: ElevatedButton.styleFrom()),
      // // OutlinedButton主题
      // // outlinedButtonTheme: outlinedButtonTheme,
      // // TextSelection主题
      // // textSelectionTheme: textSelectionTheme,
      // // DataTable主题
      // // dataTableTheme: dataTableTheme,
      // // 一个临时标志，允许应用程序选择对 TextField OutlineInputBorder中的浮动标签的Y坐标进行小的修正
      // fixTextFieldOutlineLabel: false,
      // // 一个临时标志，允许应用程序选择加入新的TextSelectionTheme，其新默认设置为cursorColor和textSelectionHandleColor
      // useTextSelectionTheme: false,
      );
}

///
MaterialColor hexColor2MaterialColor({Color? color, int? hexColor}) {
  assert(color != null || hexColor != null);

  final _color = color ?? Color(hexColor!);
  final _hexColor = hexColor ?? colorToInt(colorToHex(_color));

  final r = _color.red;
  final g = _color.green;
  final b = _color.blue;

  return MaterialColor(
    _hexColor,
    <int, Color>{
      50: Color.fromRGBO(r, g, b, .1),
      100: Color.fromRGBO(r, g, b, .2),
      200: Color.fromRGBO(r, g, b, .3),
      300: Color.fromRGBO(r, g, b, .4),
      400: Color.fromRGBO(r, g, b, .5),
      500: Color.fromRGBO(r, g, b, .6),
      600: Color.fromRGBO(r, g, b, .7),
      700: Color.fromRGBO(r, g, b, .8),
      800: Color.fromRGBO(r, g, b, .9),
      900: Color.fromRGBO(r, g, b, 1),
    },
  );
}

/// Prefixes a hash sign if [leadingHashSign] is set to `true` (default is `true`).
String colorToHex(Color color, {bool leadingHashSign = false}) {
  final r = color.red;
  final g = color.green;
  final b = color.blue;
  final a = color.alpha;

  return '${leadingHashSign ? '#' : ''}'
      '${a.toRadixString(16).padLeft(2, '0')}'
      '${r.toRadixString(16).padLeft(2, '0')}'
      '${g.toRadixString(16).padLeft(2, '0')}'
      '${b.toRadixString(16).padLeft(2, '0')}';
}

///
int colorToInt(String hexColor) {
  var _hexColor = hexColor.toUpperCase().replaceAll('#', '');

  if (_hexColor.length == 6) {
    _hexColor = 'FF$_hexColor';
  }

  return int.parse(_hexColor, radix: 16);
}
