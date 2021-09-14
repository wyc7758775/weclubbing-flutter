part of 'theme_2.dart';

/// 自定义主题数据
@immutable
class DSThemeData with Diagnosticable {
  /// 构造
  factory DSThemeData({
    ThemeData? systemThemeData,
    DSColorSchemeData? colorSchemeData,
    DSTextThemeData? textThemeData,
    DSIconThemeData? iconThemeData,
    DSImageThemeData? imageThemeData,
    DSTouchableThemeData? touchableThemeData,
    DSButtonThemeData? buttonThemeData,
    DSCellGroupThemeData? cellGroupThemeData,
    DSCellThemeData? cellThemeData,
    DSLoadingThemeData? loadingThemeData,
    DSNavBarThemeData? navBarThemeData,
    DSToastThemeData? toastThemeData,
    DSPickerThemeData? pickerThemeData,
    DSFieldThemeData? fieldThemeData,
    DSDialogThemeData? dialogThemeData,
    DSActionSheetThemeData? actionSheetThemeData,
    DSSliderThemeData? sliderThemeData,
    DSSwitchThemeData? switchThemeData,
    DSUploaderThemeData? uploaderThemeData,
    DSDividerThemeData? dividerThemeData,
    DSIndexBarThemeData? indexBarThemeData,
    DSSearchThemeData? searchThemeData,
    DSBadgeThemeData? badgeThemeData,
    DSBubbleThemeData? bubbleThemeData,
    DSGridThemeData? gridThemeData,
    DSTagThemeData? tagThemeData,
    DSDropdownMenuThemeData? dropdownMenuThemeData,
    DSPopoverThemeData? popoverThemeData,
    DSCollapseThemeData? collapseThemeData,
    DSNoticeBarThemeData? noticeBarThemeData,
    DSStepperThemeData? stepperThemeData,
    DSTabViewThemeData? tabViewThemeData,
    DSTabBarThemeData? tabBarThemeData,
    DSSidebarThemeData? sidebarThemeData,
  }) {
    return DSThemeData.raw(
      stepperThemeData:
          stepperThemeData ?? DSThemeData.light().stepperThemeData,
      systemThemeData: systemThemeData ?? DSThemeData.light().systemThemeData,
      colorSchemeData: colorSchemeData ?? DSThemeData.light().colorSchemeData,
      textThemeData: textThemeData ?? DSThemeData.light().textThemeData,
      iconThemeData: iconThemeData ?? DSThemeData.light().iconThemeData,
      imageThemeData: imageThemeData ?? DSThemeData.light().imageThemeData,
      touchableThemeData:
          touchableThemeData ?? DSThemeData.light().touchableThemeData,
      buttonThemeData: buttonThemeData ?? DSThemeData.light().buttonThemeData,
      cellGroupThemeData:
          cellGroupThemeData ?? DSThemeData.light().cellGroupThemeData,
      cellThemeData: cellThemeData ?? DSThemeData.light().cellThemeData,
      loadingThemeData:
          loadingThemeData ?? DSThemeData.light().loadingThemeData,
      navBarThemeData: navBarThemeData ?? DSThemeData.light().navBarThemeData,
      toastThemeData: toastThemeData ?? DSThemeData.light().toastThemeData,
      pickerThemeData: pickerThemeData ?? DSThemeData.light().pickerThemeData,
      fieldThemeData: fieldThemeData ?? DSThemeData.light().fieldThemeData,
      dialogThemeData: dialogThemeData ?? DSThemeData.light().dialogThemeData,
      actionSheetThemeData:
          actionSheetThemeData ?? DSThemeData.light().actionSheetThemeData,
      sliderThemeData: sliderThemeData ?? DSThemeData.light().sliderThemeData,
      switchThemeData: switchThemeData ?? DSThemeData.light().switchThemeData,
      uploaderThemeData:
          uploaderThemeData ?? DSThemeData.light().uploaderThemeData,
      dividerThemeData:
          dividerThemeData ?? DSThemeData.light().dividerThemeData,
      indexBarThemeData:
          indexBarThemeData ?? DSThemeData.light().indexBarThemeData,
      searchThemeData: searchThemeData ?? DSThemeData.light().searchThemeData,
      badgeThemeData: badgeThemeData ?? DSThemeData.light().badgeThemeData,
      bubbleThemeData: bubbleThemeData ?? DSThemeData.light().bubbleThemeData,
      gridThemeData: gridThemeData ?? DSThemeData.light().gridThemeData,
      tagThemeData: tagThemeData ?? DSThemeData.light().tagThemeData,
      dropdownMenuThemeData:
          dropdownMenuThemeData ?? DSThemeData.light().dropdownMenuThemeData,
      popoverThemeData:
          popoverThemeData ?? DSThemeData.light().popoverThemeData,
      collapseThemeData:
          collapseThemeData ?? DSThemeData.light().collapseThemeData,
      tabViewThemeData:
          tabViewThemeData ?? DSThemeData.light().tabViewThemeData,
      noticeBarThemeData:
          noticeBarThemeData ?? DSThemeData.light().noticeBarThemeData,
      tabBarThemeData: tabBarThemeData ?? DSThemeData.light().tabBarThemeData,
      sidebarThemeData:
          sidebarThemeData ?? DSThemeData.light().sidebarThemeData,
    );
  }

  /// 主题数据
  const DSThemeData.raw({
    required this.stepperThemeData,
    required this.systemThemeData,
    required this.colorSchemeData,
    required this.textThemeData,
    required this.iconThemeData,
    required this.imageThemeData,
    required this.touchableThemeData,
    required this.buttonThemeData,
    required this.cellGroupThemeData,
    required this.cellThemeData,
    required this.loadingThemeData,
    required this.navBarThemeData,
    required this.toastThemeData,
    required this.pickerThemeData,
    required this.fieldThemeData,
    required this.dialogThemeData,
    required this.actionSheetThemeData,
    required this.sliderThemeData,
    required this.switchThemeData,
    required this.uploaderThemeData,
    required this.dividerThemeData,
    required this.indexBarThemeData,
    required this.searchThemeData,
    required this.badgeThemeData,
    required this.bubbleThemeData,
    required this.gridThemeData,
    required this.tagThemeData,
    required this.dropdownMenuThemeData,
    required this.popoverThemeData,
    required this.collapseThemeData,
    required this.noticeBarThemeData,
    required this.tabViewThemeData,
    required this.tabBarThemeData,
    required this.sidebarThemeData,
  });

  /// 系统主题
  final ThemeData systemThemeData;

  /// 色系主题
  final DSColorSchemeData colorSchemeData;

  /// 文本主题
  final DSTextThemeData textThemeData;

  /// 图标主题
  final DSIconThemeData iconThemeData;

  /// 图片主题
  final DSImageThemeData imageThemeData;

  /// 触摸点击主题
  final DSTouchableThemeData touchableThemeData;

  /// 按钮主题
  final DSButtonThemeData buttonThemeData;

  /// 单元格组主题
  final DSCellGroupThemeData cellGroupThemeData;

  /// 单元格主题
  final DSCellThemeData cellThemeData;

  /// 加载主题
  final DSLoadingThemeData loadingThemeData;

  /// 导航栏主题
  final DSNavBarThemeData navBarThemeData;

  /// 轻提示主题
  final DSToastThemeData toastThemeData;

  /// 选择器主题
  final DSPickerThemeData pickerThemeData;

  /// 输入框主题
  final DSFieldThemeData fieldThemeData;

  /// 搜索框主题
  final DSSearchThemeData searchThemeData;

  /// 索引栏主题
  final DSIndexBarThemeData indexBarThemeData;

  /// 对话框主题
  final DSDialogThemeData dialogThemeData;

  /// 动作面板主题
  final DSActionSheetThemeData actionSheetThemeData;

  /// 滑块主题
  final DSSliderThemeData sliderThemeData;

  /// 开关主题
  final DSSwitchThemeData switchThemeData;

  /// 文件上传主题
  final DSUploaderThemeData uploaderThemeData;

  /// 分割线
  final DSDividerThemeData dividerThemeData;

  /// 徽标主题
  final DSBadgeThemeData badgeThemeData;

  /// 步进器
  final DSStepperThemeData stepperThemeData;

  /// 气泡框主题
  final DSBubbleThemeData bubbleThemeData;

  /// 宫格主题
  final DSGridThemeData gridThemeData;

  /// 标签主题
  final DSTagThemeData tagThemeData;

  /// 下拉菜单主题
  final DSDropdownMenuThemeData dropdownMenuThemeData;

  /// 气泡弹框主题
  final DSPopoverThemeData popoverThemeData;

  /// 折叠面板主题
  final DSCollapseThemeData collapseThemeData;

  ///标签页主题
  final DSTabViewThemeData tabViewThemeData;

  /// 通知栏主题
  final DSNoticeBarThemeData noticeBarThemeData;

  ///标签栏主题
  final DSTabBarThemeData tabBarThemeData;

  ///侧边导航主题
  final DSSidebarThemeData sidebarThemeData;

  /// 亮色
  factory DSThemeData.light() => DSThemeData(
        systemThemeData: ThemeData.light(),
        colorSchemeData: const DSColorSchemeData.light(),
        textThemeData: const DSTextThemeData.light(),
        iconThemeData: const DSIconThemeData.light(),
        imageThemeData: const DSImageThemeData.light(),
        touchableThemeData: const DSTouchableThemeData.light(),
        buttonThemeData: const DSButtonThemeData.light(),
        cellGroupThemeData: const DSCellGroupThemeData.light(),
        cellThemeData: const DSCellThemeData.light(),
        loadingThemeData: const DSLoadingThemeData.light(),
        navBarThemeData: const DSNavBarThemeData.light(),
        toastThemeData: const DSToastThemeData.light(),
        pickerThemeData: const DSPickerThemeData.light(),
        fieldThemeData: const DSFieldThemeData.light(),
        dialogThemeData: const DSDialogThemeData.light(),
        actionSheetThemeData: const DSActionSheetThemeData.light(),
        sliderThemeData: const DSSliderThemeData.light(),
        switchThemeData: const DSSwitchThemeData.light(),
        uploaderThemeData: const DSUploaderThemeData.light(),
        dividerThemeData: const DSDividerThemeData.light(),
        indexBarThemeData: const DSIndexBarThemeData.light(),
        searchThemeData: const DSSearchThemeData.light(),
        badgeThemeData: const DSBadgeThemeData.light(),
        bubbleThemeData: const DSBubbleThemeData.light(),
        gridThemeData: const DSGridThemeData.light(),
        tagThemeData: const DSTagThemeData.light(),
        dropdownMenuThemeData: const DSDropdownMenuThemeData.light(),
        popoverThemeData: const DSPopoverThemeData.light(),
        collapseThemeData: const DSCollapseThemeData.light(),
        noticeBarThemeData: const DSNoticeBarThemeData.light(),
        stepperThemeData: const DSStepperThemeData.light(),
        tabViewThemeData: const DSTabViewThemeData.light(),
        tabBarThemeData: const DSTabBarThemeData.light(),
        sidebarThemeData: const DSSidebarThemeData.light(),
      );

  /// 暗黑
  factory DSThemeData.dark() => DSThemeData(
        systemThemeData: ThemeData.dark(),
        colorSchemeData: const DSColorSchemeData.dark(),
        textThemeData: const DSTextThemeData.dark(),
        iconThemeData: const DSIconThemeData.dark(),
        imageThemeData: const DSImageThemeData.dark(),
        touchableThemeData: const DSTouchableThemeData.dark(),
        buttonThemeData: const DSButtonThemeData.dark(),
        cellGroupThemeData: const DSCellGroupThemeData.dark(),
        cellThemeData: const DSCellThemeData.dark(),
        loadingThemeData: const DSLoadingThemeData.dark(),
        navBarThemeData: const DSNavBarThemeData.dark(),
        toastThemeData: const DSToastThemeData.dark(),
        pickerThemeData: const DSPickerThemeData.dark(),
        fieldThemeData: const DSFieldThemeData.dark(),
        dialogThemeData: const DSDialogThemeData.dark(),
        actionSheetThemeData: const DSActionSheetThemeData.dark(),
        sliderThemeData: const DSSliderThemeData.dark(),
        switchThemeData: const DSSwitchThemeData.dark(),
        uploaderThemeData: const DSUploaderThemeData.dark(),
        dividerThemeData: const DSDividerThemeData.dark(),
        indexBarThemeData: const DSIndexBarThemeData.dark(),
        searchThemeData: const DSSearchThemeData.dark(),
        badgeThemeData: const DSBadgeThemeData.dark(),
        bubbleThemeData: const DSBubbleThemeData.dark(),
        gridThemeData: const DSGridThemeData.dark(),
        tagThemeData: const DSTagThemeData.dark(),
        dropdownMenuThemeData: const DSDropdownMenuThemeData.dark(),
        popoverThemeData: const DSPopoverThemeData.dark(),
        collapseThemeData: const DSCollapseThemeData.dark(),
        noticeBarThemeData: const DSNoticeBarThemeData.dark(),
        stepperThemeData: const DSStepperThemeData.dark(),
        tabViewThemeData: const DSTabViewThemeData.dark(),
        tabBarThemeData: const DSTabBarThemeData.dark(),
        sidebarThemeData: const DSSidebarThemeData.dark(),
      );

  /// 回退
  factory DSThemeData.fallback() => DSThemeData.light();

  /// 拷贝
  DSThemeData copyWith({
    Brightness? brightness,
    ThemeData? systemThemeData,
    DSColorSchemeData? colorSchemeData,
    DSTextThemeData? textThemeData,
    DSIconThemeData? iconThemeData,
    DSImageThemeData? imageThemeData,
    DSTouchableThemeData? touchableThemeData,
    DSButtonThemeData? buttonThemeData,
    DSCellGroupThemeData? cellGroupThemeData,
    DSCellThemeData? cellThemeData,
    DSLoadingThemeData? loadingThemeData,
    DSNavBarThemeData? navBarThemeData,
    DSToastThemeData? toastThemeData,
    DSPickerThemeData? pickerThemeData,
    DSFieldThemeData? fieldThemeData,
    DSDialogThemeData? dialogThemeData,
    DSActionSheetThemeData? actionSheetThemeData,
    DSSliderThemeData? sliderThemeData,
    DSSwitchThemeData? switchThemeData,
    DSUploaderThemeData? uploaderThemeData,
    DSDividerThemeData? dividerThemeData,
    DSIndexBarThemeData? indexBarThemeData,
    DSSearchThemeData? searchThemeData,
    DSBadgeThemeData? badgeThemeData,
    DSBubbleThemeData? bubbleThemeData,
    DSGridThemeData? gridThemeData,
    DSTagThemeData? tagThemeData,
    DSDropdownMenuThemeData? dropdownMenuThemeData,
    DSPopoverThemeData? popoverThemeData,
    DSCollapseThemeData? collapseThemeData,
    DSStepperThemeData? stepperThemeData,
    DSNoticeBarThemeData? noticeBarThemeData,
    DSTabViewThemeData? tabViewThemeData,
    DSTabBarThemeData? tabBarThemeData,
    DSSidebarThemeData? sidebarThemeData,
  }) {
    return DSThemeData.raw(
      stepperThemeData: stepperThemeData ?? this.stepperThemeData,
      systemThemeData: systemThemeData ?? this.systemThemeData,
      colorSchemeData: colorSchemeData ?? this.colorSchemeData,
      textThemeData: textThemeData ?? this.textThemeData,
      iconThemeData: iconThemeData ?? this.iconThemeData,
      imageThemeData: imageThemeData ?? this.imageThemeData,
      touchableThemeData: touchableThemeData ?? this.touchableThemeData,
      buttonThemeData: buttonThemeData ?? this.buttonThemeData,
      cellGroupThemeData: cellGroupThemeData ?? this.cellGroupThemeData,
      cellThemeData: cellThemeData ?? this.cellThemeData,
      loadingThemeData: loadingThemeData ?? this.loadingThemeData,
      navBarThemeData: navBarThemeData ?? this.navBarThemeData,
      toastThemeData: toastThemeData ?? this.toastThemeData,
      pickerThemeData: pickerThemeData ?? this.pickerThemeData,
      fieldThemeData: fieldThemeData ?? this.fieldThemeData,
      dialogThemeData: dialogThemeData ?? this.dialogThemeData,
      actionSheetThemeData: actionSheetThemeData ?? this.actionSheetThemeData,
      sliderThemeData: sliderThemeData ?? this.sliderThemeData,
      switchThemeData: switchThemeData ?? this.switchThemeData,
      uploaderThemeData: uploaderThemeData ?? this.uploaderThemeData,
      dividerThemeData: dividerThemeData ?? this.dividerThemeData,
      indexBarThemeData: indexBarThemeData ?? this.indexBarThemeData,
      searchThemeData: searchThemeData ?? this.searchThemeData,
      badgeThemeData: badgeThemeData ?? this.badgeThemeData,
      bubbleThemeData: bubbleThemeData ?? this.bubbleThemeData,
      gridThemeData: gridThemeData ?? this.gridThemeData,
      tagThemeData: tagThemeData ?? this.tagThemeData,
      dropdownMenuThemeData:
          dropdownMenuThemeData ?? this.dropdownMenuThemeData,
      popoverThemeData: popoverThemeData ?? this.popoverThemeData,
      collapseThemeData: collapseThemeData ?? this.collapseThemeData,
      noticeBarThemeData: noticeBarThemeData ?? this.noticeBarThemeData,
      tabViewThemeData: tabViewThemeData ?? this.tabViewThemeData,
      tabBarThemeData: tabBarThemeData ?? this.tabBarThemeData,
      sidebarThemeData: sidebarThemeData ?? this.sidebarThemeData,
    );
  }

  /// 线性插值
  // ignore: prefer_constructors_over_static_methods
  static DSThemeData lerp(DSThemeData a, DSThemeData b, double t) {
    return DSThemeData.raw(
      systemThemeData: ThemeData.lerp(a.systemThemeData, b.systemThemeData, t),
      colorSchemeData:
          DSColorSchemeData.lerp(a.colorSchemeData, b.colorSchemeData, t),
      textThemeData: DSTextThemeData.lerp(a.textThemeData, b.textThemeData, t),
      iconThemeData: DSIconThemeData.lerp(a.iconThemeData, b.iconThemeData, t),
      imageThemeData:
          DSImageThemeData.lerp(a.imageThemeData, b.imageThemeData, t),
      touchableThemeData: DSTouchableThemeData.lerp(
          a.touchableThemeData, b.touchableThemeData, t),
      buttonThemeData:
          DSButtonThemeData.lerp(a.buttonThemeData, b.buttonThemeData, t),
      cellGroupThemeData: DSCellGroupThemeData.lerp(
          a.cellGroupThemeData, b.cellGroupThemeData, t),
      cellThemeData: DSCellThemeData.lerp(a.cellThemeData, b.cellThemeData, t),
      loadingThemeData:
          DSLoadingThemeData.lerp(a.loadingThemeData, b.loadingThemeData, t),
      navBarThemeData:
          DSNavBarThemeData.lerp(a.navBarThemeData, b.navBarThemeData, t),
      toastThemeData:
          DSToastThemeData.lerp(a.toastThemeData, b.toastThemeData, t),
      pickerThemeData:
          DSPickerThemeData.lerp(a.pickerThemeData, b.pickerThemeData, t),
      fieldThemeData:
          DSFieldThemeData.lerp(a.fieldThemeData, b.fieldThemeData, t),
      dialogThemeData:
          DSDialogThemeData.lerp(a.dialogThemeData, b.dialogThemeData, t),
      actionSheetThemeData: DSActionSheetThemeData.lerp(
          a.actionSheetThemeData, b.actionSheetThemeData, t),
      sliderThemeData:
          DSSliderThemeData.lerp(a.sliderThemeData, b.sliderThemeData, t),
      switchThemeData:
          DSSwitchThemeData.lerp(a.switchThemeData, b.switchThemeData, t),
      uploaderThemeData:
          DSUploaderThemeData.lerp(a.uploaderThemeData, b.uploaderThemeData, t),
      dividerThemeData:
          DSDividerThemeData.lerp(a.dividerThemeData, b.dividerThemeData, t),
      indexBarThemeData:
          DSIndexBarThemeData.lerp(a.indexBarThemeData, b.indexBarThemeData, t),
      searchThemeData:
          DSSearchThemeData.lerp(a.searchThemeData, b.searchThemeData, t),
      badgeThemeData:
          DSBadgeThemeData.lerp(a.badgeThemeData, b.badgeThemeData, t),
      bubbleThemeData:
          DSBubbleThemeData.lerp(a.bubbleThemeData, b.bubbleThemeData, t),
      gridThemeData: DSGridThemeData.lerp(a.gridThemeData, b.gridThemeData, t),
      tagThemeData: DSTagThemeData.lerp(a.tagThemeData, b.tagThemeData, t),
      dropdownMenuThemeData: DSDropdownMenuThemeData.lerp(
          a.dropdownMenuThemeData, b.dropdownMenuThemeData, t),
      popoverThemeData:
          DSPopoverThemeData.lerp(a.popoverThemeData, b.popoverThemeData, t),
      collapseThemeData:
          DSCollapseThemeData.lerp(a.collapseThemeData, b.collapseThemeData, t),
      stepperThemeData:
          DSStepperThemeData.lerp(a.stepperThemeData, b.stepperThemeData, t),
      tabViewThemeData:
          DSTabViewThemeData.lerp(a.tabViewThemeData, b.tabViewThemeData, t),
      noticeBarThemeData: DSNoticeBarThemeData.lerp(
          a.noticeBarThemeData, b.noticeBarThemeData, t),
      tabBarThemeData:
          DSTabBarThemeData.lerp(a.tabBarThemeData, b.tabBarThemeData, t),
      sidebarThemeData:
          DSSidebarThemeData.lerp(a.sidebarThemeData, b.sidebarThemeData, t),
    );
  }

  /// 相等判断
  @override
  bool operator ==(Object other) {
    if (other.runtimeType != runtimeType) {
      return false;
    }
    return other is DSThemeData &&
        other.systemThemeData == systemThemeData &&
        other.colorSchemeData == colorSchemeData &&
        other.textThemeData == textThemeData &&
        other.iconThemeData == iconThemeData &&
        other.imageThemeData == imageThemeData &&
        other.touchableThemeData == touchableThemeData &&
        other.buttonThemeData == buttonThemeData &&
        other.cellGroupThemeData == cellGroupThemeData &&
        other.cellThemeData == cellThemeData &&
        other.loadingThemeData == loadingThemeData &&
        other.navBarThemeData == navBarThemeData &&
        other.toastThemeData == toastThemeData &&
        other.pickerThemeData == pickerThemeData &&
        other.fieldThemeData == fieldThemeData &&
        other.dialogThemeData == dialogThemeData &&
        other.actionSheetThemeData == actionSheetThemeData &&
        other.sliderThemeData == sliderThemeData &&
        other.switchThemeData == switchThemeData &&
        other.uploaderThemeData == uploaderThemeData &&
        other.dividerThemeData == dividerThemeData &&
        other.indexBarThemeData == indexBarThemeData &&
        other.searchThemeData == searchThemeData &&
        other.badgeThemeData == badgeThemeData &&
        other.bubbleThemeData == bubbleThemeData &&
        other.gridThemeData == gridThemeData &&
        other.tagThemeData == tagThemeData &&
        other.dropdownMenuThemeData == dropdownMenuThemeData &&
        other.popoverThemeData == popoverThemeData &&
        other.collapseThemeData == collapseThemeData &&
        other.stepperThemeData == stepperThemeData &&
        other.tabBarThemeData == tabBarThemeData &&
        other.sidebarThemeData == sidebarThemeData;
  }

  /// 哈希码
  @override
  int get hashCode {
    final List<Object?> values = <Object?>[
      systemThemeData,
      colorSchemeData,
      textThemeData,
      iconThemeData,
      imageThemeData,
      touchableThemeData,
      buttonThemeData,
      cellGroupThemeData,
      cellThemeData,
      loadingThemeData,
      navBarThemeData,
      toastThemeData,
      pickerThemeData,
      fieldThemeData,
      dialogThemeData,
      actionSheetThemeData,
      sliderThemeData,
      switchThemeData,
      uploaderThemeData,
      dividerThemeData,
      indexBarThemeData,
      searchThemeData,
      badgeThemeData,
      bubbleThemeData,
      gridThemeData,
      tagThemeData,
      dropdownMenuThemeData,
      popoverThemeData,
      collapseThemeData,
      noticeBarThemeData,
      stepperThemeData,
      tabViewThemeData,
      tabBarThemeData,
      sidebarThemeData,
    ];
    return hashList(values);
  }

  /// 调试填充属性
  // @override
  // void debugFillProperties(DiagnosticPropertiesBuilder properties) {
  //   super.debugFillProperties(properties);
  //   final DSThemeData defaultData = DSThemeData.fallback();
  //   properties.add(EnumProperty<ThemeData>('systemThemeData', systemThemeData,
  //       defaultValue: defaultData.systemThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSColorSchemeData>(
  //       'colorSchemeData', colorSchemeData,
  //       defaultValue: defaultData.colorSchemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSTextThemeData>('textThemeData', textThemeData,
  //       defaultValue: defaultData.textThemeData, level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSIconThemeData>('textThemeData', iconThemeData,
  //       defaultValue: defaultData.iconThemeData, level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSImageThemeData>(
  //       'imageThemeData', imageThemeData,
  //       defaultValue: defaultData.imageThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSTouchableThemeData>(
  //       'touchableThemeData', touchableThemeData,
  //       defaultValue: defaultData.touchableThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSButtonThemeData>(
  //       'buttonThemeData', buttonThemeData,
  //       defaultValue: defaultData.buttonThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSCellGroupThemeData>(
  //       'cellGroupThemeData', cellGroupThemeData,
  //       defaultValue: defaultData.cellGroupThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSCellThemeData>('cellThemeData', cellThemeData,
  //       defaultValue: defaultData.cellThemeData, level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSLoadingThemeData>(
  //       'loadingThemeData', loadingThemeData,
  //       defaultValue: defaultData.loadingThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSNavBarThemeData>(
  //       'navBarThemeData', navBarThemeData,
  //       defaultValue: defaultData.navBarThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSToastThemeData>(
  //       'toastThemeData', toastThemeData,
  //       defaultValue: defaultData.toastThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSPickerThemeData>(
  //       'pickerThemeData', pickerThemeData,
  //       defaultValue: defaultData.pickerThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSFieldThemeData>(
  //       'fieldThemeData', fieldThemeData,
  //       defaultValue: defaultData.fieldThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSDialogThemeData>(
  //       'dialogThemeData', dialogThemeData,
  //       defaultValue: defaultData.dialogThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSActionSheetThemeData>(
  //       'actionSheetThemeData', actionSheetThemeData,
  //       defaultValue: defaultData.actionSheetThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSDividerThemeData>(
  //       'dividerThemeData', dividerThemeData,
  //       defaultValue: defaultData.dividerThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSIndexBarThemeData>(
  //       'indexBarThemeData', indexBarThemeData,
  //       defaultValue: defaultData.indexBarThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSSearchThemeData>(
  //       'searchThemeData', searchThemeData,
  //       defaultValue: defaultData.searchThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSBadgeThemeData>(
  //       'badgeThemeData', badgeThemeData,
  //       defaultValue: defaultData.badgeThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSBubbleThemeData>(
  //       'bubbleThemeData', bubbleThemeData,
  //       defaultValue: defaultData.bubbleThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSGridThemeData>('gridThemeData', gridThemeData,
  //       defaultValue: defaultData.gridThemeData, level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSTagThemeData>('tagThemeData', tagThemeData,
  //       defaultValue: defaultData.tagThemeData, level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSDropdownMenuThemeData>(
  //       'dropdownMenuThemeData', dropdownMenuThemeData,
  //       defaultValue: defaultData.dropdownMenuThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSPopoverThemeData>(
  //       'popoverThemeData', popoverThemeData,
  //       defaultValue: defaultData.popoverThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSCollapseThemeData>(
  //       'collapseThemeData', collapseThemeData,
  //       defaultValue: defaultData.tagThemeData, level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSStepperThemeData>(
  //       'stepperThemeData', stepperThemeData,
  //       defaultValue: defaultData.stepperThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSTabViewThemeData>(
  //       'tabViewThemeData', tabViewThemeData,
  //       defaultValue: defaultData.tabViewThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSTabBarThemeData>(
  //       'tabBarThemeData', tabBarThemeData,
  //       defaultValue: defaultData.tabBarThemeData,
  //       level: DiagnosticLevel.debug));
  //   properties.add(EnumProperty<DSSidebarThemeData>(
  //       'sidebarThemeData', sidebarThemeData,
  //       defaultValue: defaultData.sidebarThemeData,
  //       level: DiagnosticLevel.debug));
  // }
}
