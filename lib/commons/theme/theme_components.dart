import 'package:weclubbing/design_widgets/action_sheet/action_sheet_model_theme.dart';
import 'package:weclubbing/design_widgets/action_sheet/action_sheet_theme.dart';
import 'package:weclubbing/design_widgets/calendar/calendar_theme.dart';
import 'package:weclubbing/design_widgets/cascader/cascaded_theme.dart';
import 'package:weclubbing/design_widgets/checkbox/checkbox_group_theme.dart';
import 'package:weclubbing/design_widgets/checkbox/checkbox_theme.dart';
import 'package:weclubbing/design_widgets/design_widgets.dart';
import 'package:weclubbing/design_widgets/dialog/dialog_theme.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_header_theme.dart';
import 'package:weclubbing/design_widgets/dropdown_menu/dropdown_menu_option_theme.dart';
import 'package:weclubbing/design_widgets/pop_over/pop_over_theme.dart';
import 'package:weclubbing/design_widgets/popup/popup_theme.dart';
import 'package:weclubbing/design_widgets/progress/progress_theme.dart';
import 'package:weclubbing/design_widgets/radio/radio_group_theme.dart';
import 'package:weclubbing/design_widgets/radio/radio_theme.dart';
import 'package:weclubbing/design_widgets/rate/rate_theme.dart';
import 'package:weclubbing/design_widgets/share_sheet/share_sheet_model_theme.dart';
import 'package:weclubbing/design_widgets/share_sheet/share_sheet_theme.dart';
import 'package:weclubbing/design_widgets/slider/slider_theme.dart';
import 'package:weclubbing/design_widgets/steps/steps_theme.dart';
import 'package:weclubbing/design_widgets/toast/toast_theme.dart';

/// 设计规范-组件规范
class ThemeComponents {
  /// 构造
  ThemeComponents({
    /// Basic Components(基础组件)
    required this.buttonTheme,
    required this.cellGroupTheme,
    required this.cellTheme,
    required this.iconTheme,
    required this.imageTheme,
    required this.toastTheme,
    required this.popupTheme,

    /// Form Components(表单组件)
    required this.calendarTheme,
    required this.cascadedTheme,
    required this.checkboxGroupTheme,
    required this.checkboxTheme,
    required this.fieldTheme,
    required this.passwordInputTheme,
    required this.pickerTheme,
    required this.radioTheme,
    required this.radioGroupTheme,
    required this.rateTheme,
    required this.searchTheme,
    required this.sliderTheme,
    required this.stepperTheme,
    required this.switchTheme,
    required this.uploaderTheme,

    /// Action Components(反馈组件)
    required this.actionSheetTheme,
    required this.actionSheetModelTheme,
    required this.dialogTheme,
    required this.dropdownHeaderTheme,
    required this.dropdownMenuOptionTheme,
    required this.loadingTheme,
    required this.swipeCellTheme,
    required this.notifyTheme,
    required this.shareSheetTheme,
    required this.shareSheetModelTheme,

    /// Display Components(展示组件)
    required this.badgeTheme,
    required this.circleProgress,
    required this.collapseTheme,
    required this.countDownTheme,
    required this.dividerTheme,
    required this.noticeBarTheme,
    required this.popOverTheme,
    required this.progressTheme,
    required this.stepsTheme,
    required this.swipeTheme,
    required this.tagTheme,

    /// Navigation Components(导航组件)
    required this.gridTheme,
    required this.navBarTheme,
    required this.sidebarTheme,
    required this.tabBarTheme,
    required this.treeSelectTheme,
  });

  /// Basic Components(基础组件)

  /// 按钮规范
  final DSButtonTheme buttonTheme;

  /// 单元格组规范
  final DSCellGroupTheme cellGroupTheme;

  /// 单元格规范
  final DSCellTheme cellTheme;

  /// 图标规范
  final DSIconTheme iconTheme;

  /// 图片规范
  final DSImageTheme imageTheme;

  /// 轻提示规范
  final DSToastTheme toastTheme;

  /// popup 展示层规范
  final DSPopupTheme popupTheme;

  /// Form Components(表单组件)

  /// 日历规范
  final DSCalendarTheme calendarTheme;

  /// 级联选择规范
  final DSCascadedTheme cascadedTheme;

  /// 多选框组规范
  final DSCheckboxGroupTheme checkboxGroupTheme;

  /// 多选框规范
  final DSCheckboxTheme checkboxTheme;

  /// 输入框规范
  final DSFieldTheme fieldTheme;

  /// 密码输入框规范
  final DSPasswordInputTheme passwordInputTheme;

  /// 选择器规范
  final DSPickerTheme pickerTheme;

  /// 单选框组规范
  final DSRadioGroupTheme radioGroupTheme;

  /// 单选框规范
  final DSRadioTheme radioTheme;

  /// 评分规范
  final DSRateTheme rateTheme;

  /// 搜索规范
  final DSSearchTheme searchTheme;

  /// 滑块规范
  final DSSliderTheme sliderTheme;

  /// stepper 步进器
  final DSStepperTheme stepperTheme;

  /// Switch 开关规范
  final DSSwitchTheme switchTheme;

  /// Uploader 文件上传规范
  final DSUploaderTheme uploaderTheme;

  /// Action Components(反馈组件)

  /// ActionSheet 动作面板
  final DSActionSheetTheme actionSheetTheme;
  final DSActionSheetModelTheme actionSheetModelTheme;

  /// Dialog弹出框
  final DSDialogTheme dialogTheme;

  /// dropdownMenu 下拉菜单
  final DSDropdownHeaderTheme dropdownHeaderTheme;

  /// dropdownMenuOption 下拉菜单选项
  final DSDropdownMenuOptionTheme dropdownMenuOptionTheme;

  /// Loading 加载
  final DSLoadingTheme loadingTheme;

  /// SwipeCell 滑动单元格
  final DSSwipeCellTheme swipeCellTheme;

  /// Notify 消息通知
  final DSNotifyTheme notifyTheme;

  /// ShareSheet 分享面板
  final DSShareSheetTheme shareSheetTheme;
  final DSShareSheetModelTheme shareSheetModelTheme;

  /// Display Components(展示组件)

  /// 徽标规范
  final DSBadgeTheme badgeTheme;

  /// 环形进度条规范
  final DSCircleProgressTheme circleProgress;

  /// 折叠面板规范
  final DSCollapseTheme collapseTheme;

  /// 倒计时规范
  final DSCountDownTheme countDownTheme;

  /// 分割线规范
  final DSDividerTheme dividerTheme;

  /// 通知栏规范
  final DSNoticeBarTheme noticeBarTheme;

  /// 气泡规范
  final DSPopOverTheme popOverTheme;

  /// progress 进度条
  final DSProgressTheme progressTheme;

  /// 步骤条规范
  final DSStepsTheme stepsTheme;

  /// 轮播规范
  final DSSwipeTheme swipeTheme;

  /// 标签规范
  final DSTagTheme tagTheme;

  /// Navigation Components(导航组件)

  /// 宫格规范
  final DSGridTheme gridTheme;

  /// 导航栏规范
  final DSNavBarTheme navBarTheme;

  /// 侧边导航
  final DSSidebarTheme sidebarTheme;

  /// 标签栏规范
  final DSTabBarTheme tabBarTheme;

  /// TreeSelect 分类选择规范
  final DSTreeSelectTheme treeSelectTheme;

  /// 属性值
  T? keyValue<T>(String key) {
    final map = toMap();
    if (map.containsKey(key) && map[key] is T) {
      return map[key] as T;
    }
    return null;
  }

  /// 序列化
  Map<String, dynamic> toMap() => <String, dynamic>{
        /// Basic Components(基础组件)
        "DSButtonTheme": buttonTheme,
        "DSCellGroupTheme": cellGroupTheme,
        "DSCellTheme": cellTheme,
        "DSIconTheme": iconTheme,
        "DSImageTheme": imageTheme,
        "DSToastTheme": toastTheme,
        "DSPopupTheme": popupTheme,

        /// Form Components(表单组件)
        "DSCalendarTheme": calendarTheme,
        "DSCascadedTheme": cascadedTheme,
        "DSCheckboxGroupTheme": checkboxGroupTheme,
        "DSCheckboxTheme": checkboxTheme,
        "DSFieldTheme": fieldTheme,
        "DSPasswordInputTheme": passwordInputTheme,
        "DSPickerTheme": pickerTheme,
        "DSRadioGroupTheme": radioGroupTheme,
        "DSRadioTheme": radioTheme,
        "DSRateTheme": rateTheme,
        "DSSearchTheme": searchTheme,
        "DSSliderTheme": sliderTheme,
        "DSStepperTheme": stepperTheme,
        "DSSwitchTheme": switchTheme,
        "DSUploaderTheme": uploaderTheme,

        /// Action Components(反馈组件)
        "DSActionSheetTheme": actionSheetTheme,
        "DSActionSheetModelTheme": actionSheetModelTheme,
        "DSDialogTheme": dialogTheme,
        "DSDropdownHeaderTheme": dropdownHeaderTheme,
        "DSDropdownMenuOptionTheme": dropdownMenuOptionTheme,
        "DSLoadingTheme": loadingTheme,
        "DSSwipeCellTheme": swipeCellTheme,
        "DSNotifyTheme": notifyTheme,
        "DSShareSheetModelTheme": shareSheetModelTheme,
        "DSShareSheetTheme": shareSheetTheme,

        /// Display Components(展示组件)
        "DSBadgeTheme": badgeTheme,
        "DSCircleProgressTheme": circleProgress,
        "DSCollapseTheme": collapseTheme,
        "DSCountDownTheme": countDownTheme,
        "DSDividerTheme": dividerTheme,
        "DSNoticeBarTheme": noticeBarTheme,
        "DSPopOverTheme": popOverTheme,
        "DSProgressTheme": progressTheme,
        "DSStepsTheme": stepsTheme,
        "DSSwipeTheme": swipeTheme,
        "DSTagTheme": tagTheme,

        /// Navigation Components(导航组件)
        "DSGridTheme": gridTheme,
        "DSNavBarTheme": navBarTheme,
        "DSSidebarTheme": sidebarTheme,
        "DSTabBarTheme": tabBarTheme,
        "DSTreeSelectTheme": treeSelectTheme,
      };
}
