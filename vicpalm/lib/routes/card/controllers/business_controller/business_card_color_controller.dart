import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_card_background_colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/business_theme_key.dart';
import 'package:flutter/material.dart';

/// 控制器
class BusinessCardColorsController extends GetxController {
  /// 初始化
  BusinessCardColorsController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
  }

  /// 主题色 主要字体颜色
  final Map<String, Color> mainColor = {
    BusinessThemeKeys.c365: const Color(0xffffffff),
    BusinessThemeKeys.blue: const Color(0xffffffff),
    BusinessThemeKeys.black: const Color(0xffffffff),
    BusinessThemeKeys.yellow: const Color(0xff664630),
    BusinessThemeKeys.violet: const Color(0xffffffff),
    BusinessThemeKeys.control: const Color(0xffFFE9BE),
    BusinessThemeKeys.c51: const Color(0xFFC7EFFF),
    BusinessThemeKeys.c52: const Color(0xffFBD0B7),
  };

  /// 关联企业的背景颜色
  final Map<String, Color> relativeMerchantColor = {
    BusinessThemeKeys.c365: const Color(0xff596984),
    BusinessThemeKeys.blue: const Color(0xff3596F5),
    BusinessThemeKeys.black: const Color(0xff2A2D30),
    BusinessThemeKeys.yellow: const Color(0xffDABC83),
    BusinessThemeKeys.violet: const Color(0xff20439C),
    BusinessThemeKeys.control: const Color(0xff212528),
    BusinessThemeKeys.c51: const Color(0xff083658),
    BusinessThemeKeys.c52: const Color(0xff303440),
  };

  /// 进入企业按钮背景颜色
  final Map<String, Color> navMerchantIndexBgColor = {
    BusinessThemeKeys.c365: const Color(0xa12F506F),
    BusinessThemeKeys.blue: const Color(0xa12F506F),
    BusinessThemeKeys.black: const Color(0xa1222327),
    BusinessThemeKeys.yellow: const Color(0xa1645B4B),
    BusinessThemeKeys.violet: const Color(0xa1222327),
    BusinessThemeKeys.control: const Color(0xa1282A2F),
    BusinessThemeKeys.c51: const Color(0xa1222327),
    BusinessThemeKeys.c52: const Color(0xa1222327),
  };

  /// 按钮文体
  final Map<String, Color> buttonFontColor = {
    BusinessThemeKeys.c365: const Color(0xff666666),
    BusinessThemeKeys.blue: const Color(0xffFFFFFF),
    BusinessThemeKeys.black: const Color(0xffFFFFFF),
    BusinessThemeKeys.yellow: const Color(0xff664630),
    BusinessThemeKeys.violet: const Color(0xffFFFFFF),
    BusinessThemeKeys.control: const Color(0xffFFE9BE),
    BusinessThemeKeys.c51: const Color(0xffC7EFFF),
    BusinessThemeKeys.c52: const Color(0xffFBD0B7),
  };

  /// 按钮背景色
  final Map<String, Color> buttonBgColor = {
    BusinessThemeKeys.c365: const Color(0xffffffff),
    BusinessThemeKeys.blue: const Color(0xff3596F5),
    BusinessThemeKeys.black: const Color(0xff54595E),
    BusinessThemeKeys.yellow: const Color(0xffD3B881),
    BusinessThemeKeys.violet: const Color(0xff4D6EC4),
    BusinessThemeKeys.control: const Color(0xff4B4E4E),
    BusinessThemeKeys.c51: const Color(0xff335B80),
    BusinessThemeKeys.c52: const Color(0xff2B2429),
  };

  ///
  final Map<String, Color> businessCardBgColor = {
    BusinessThemeKeys.c365: BusinessCardBgColor.c365,
    BusinessThemeKeys.blue: BusinessCardBgColor.blue,
    BusinessThemeKeys.black: BusinessCardBgColor.black,
    BusinessThemeKeys.yellow: BusinessCardBgColor.yellow,
    BusinessThemeKeys.violet: BusinessCardBgColor.violet,
    BusinessThemeKeys.control: BusinessCardBgColor.control,
    BusinessThemeKeys.c51: BusinessCardBgColor.c51,
    BusinessThemeKeys.c52: BusinessCardBgColor.c52,
  };

  ///
  Color getMainColor(String type) {
    return mainColor[type] ?? Colors.white;
  }

  ///
  Color getRelativeMerchantColor(String type) {
    return relativeMerchantColor[type] ?? const Color(0xff3596F5);
  }

  ///
  Color getNavMerchantIndexBgColor(String type) {
    return navMerchantIndexBgColor[type] ?? const Color(0x2F506Fa1);
  }

  ///
  Color getButtonFontColor(String type) {
    return buttonFontColor[type] ?? const Color(0xFFFFFFFF);
  }

  ///
  Color getButtonBgColor(String type) {
    return buttonBgColor[type] ?? const Color(0x2F506Fa1);
  }

  ///
  Color getBusinessCardBgColor(String? type) {
    return businessCardBgColor[type] ?? const Color(0x2F506Fa1);
  }
}
