import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// create by 韦斌 on 2021/10/11 15:05
/// 说明: 名片工具类
class CardUtil {
  /// 方法
  static Map<String, Object> getStylesByMerchantType(
      {CardInfoResponseData? item}) {
    final currentData = item;

    /// 企业名字字体颜色
    var fontColor = const Color(0xFFFFFFFF);

    /// 下面其他的字体颜色
    var subFontColor = const Color(0xFFFFFFFF);
    var buttonFontColor = Colors.black;

    /// 企业头像的外边框
    var headBorderColor = Colors.black;

    if (currentData != null) {
      final ultimate = currentData.ultimate ?? '0';

      /// 判断名片是否已经失效，需要 弹窗给予删除
      var isAbleDelete = currentData.merchantStatus != '1' ||
          (currentData.merchantHidden != null &&
              currentData.merchantHidden == '1');
      if (currentData.ultimate != null && currentData.ultimate != '0') {
        isAbleDelete =
            (currentData.ultimate != '0' && currentData.ultimate != '1') ||
                (currentData.merchantHidden != null &&
                    currentData.merchantHidden == '1');
      } else if (currentData.status.toString() == '-1') {
        isAbleDelete = true;
      }

      var imageBackgroundSource = "assets/images/card/bg_Business_bule.png";
      var moreIcon = 'assets/images/card/icon_more_point.png';
      var buttonIconStatic = 'assets/images/card/icon_statistics.png';
      var buttonIconTeam = 'assets/images/card/icon_team.png';
      var buttonIconWechat = 'assets/images/card/icon_wechat.png';
      var buttonIconPartner = 'assets/images/card/icon_colleagues3.png';
      var qrIcon = "assets/images/card/icon_qr_gray.png";
      var liveIcon = "assets/images/card/icon_live.png";
      var buttonIconEmployees = 'assets/images/card/icon_employees3.png';
      var companyRoleIcon = "assets/images/card/icon.png";

      /// 6. 旗下精英人数
      var partnerBox = const Color.fromRGBO(255, 255, 255, 0.2);
      // var partnerFont = {"color": '#ffffff'};
      var partnerFont = Colors.white;

      if (currentData.merchantType != null &&
          (currentData.merchantType == 'mainStore' ||
              currentData.merchantType == 'branchStore')) {
        imageBackgroundSource = "assets/images/card/zhikong.png";
        fontColor = const Color(0xFFffecc7);
        subFontColor = const Color(0xFFffecc7);
        buttonFontColor = const Color(0xFFFFFFFF);
        headBorderColor = const Color(0xFFffecc7);
        companyRoleIcon = 'assets/images/card/icon3.png';
        buttonIconStatic = 'assets/images/card/icon_statistics_white.png';
        buttonIconTeam = 'assets/images/card/icon_team_white.png';
        buttonIconWechat = 'assets/images/card/icon_wechat_white.png';
        moreIcon = 'assets/images/card/icon_more_point_white.png';
        qrIcon = "assets/images/card/icon_qr_gray3.png";
        liveIcon = "assets/images/card/icon_live2.png";
        buttonIconPartner = 'assets/images/card/icon_colleagues1.png';
        buttonIconEmployees = 'assets/images/card/icon_employees1.png';
        partnerBox = const Color.fromRGBO(255, 236, 199, 0.2);
        partnerFont = const Color.fromRGBO(255, 136, 199, 1);
      } else if (ultimate == '1') {
        imageBackgroundSource = "assets/images/card/bg_brand_flagship.png";
        fontColor = const Color(0xFFFFFFFF);
        subFontColor = const Color(0xFFFFFFFF);
        buttonFontColor = const Color(0xFFFFFFFF);
        headBorderColor = const Color(0xFFFFFFFF);
        companyRoleIcon = 'assets/images/card/icon2.png';
        buttonIconStatic = 'assets/images/card/icon_statistics_white.png';
        buttonIconTeam = 'assets/images/card/icon_team_white.png';
        buttonIconWechat = 'assets/images/card/icon_wechat_white.png';
        moreIcon = 'assets/images/card/icon_more_point_white.png';
        qrIcon = "assets/images/card/icon_qr_gray3.png";
        liveIcon = "assets/images/card/icon_live2.png";
        buttonIconPartner = 'assets/images/card/icon_colleagues1.png';
        buttonIconEmployees = 'assets/images/card/icon_employees1.png';
        partnerBox = const Color.fromRGBO(255, 255, 255, 0.2);
        partnerFont = const Color.fromRGBO(255, 255, 255, 1);
      } else if (currentData.channel != null && currentData.channel == "1") {
        imageBackgroundSource = 'assets/images/card/bg_brand_manufacturer.png';
        fontColor = const Color(0xFF605239);
        subFontColor = const Color(0xFF605239);
        buttonFontColor = const Color(0xFF664630);
        headBorderColor = const Color(0xFF605239);
        companyRoleIcon = 'assets/images/card/icon1.png';
        buttonIconStatic = 'assets/images/card/icon_statistics_golden.png';
        buttonIconTeam = 'assets/images/card/icon_team_golden.png';
        buttonIconWechat = 'assets/images/card/icon_wechat_golden.png';
        qrIcon = "assets/images/card/icon_qr_gray2.png";
        liveIcon = "assets/images/card/icon_live2.png";
        buttonIconPartner = 'assets/images/card/icon_colleagues2.png';
        buttonIconEmployees = 'assets/images/card/icon_employees2.png';
        partnerBox = const Color.fromRGBO(96, 82, 57, 0.2);
        partnerFont = const Color.fromRGBO(96, 82, 157, 1);
      } else if (currentData.merchantType == '365') {
        imageBackgroundSource = 'assets/images/card/gerenmingpian.png';
        // companyRoleIcon = 'assets/images/card/icon3.png';
      }

      return {
        "fontColor": fontColor,
        "subFontColor": subFontColor,
        "buttonFontColor": buttonFontColor,
        "ultimate": ultimate,
        "isAbleDelete": isAbleDelete,
        "imageBackgroundSource": imageBackgroundSource,
        "moreIcon": moreIcon,
        "buttonIconStatic": buttonIconStatic,
        "buttonIconTeam": buttonIconTeam,
        "buttonIconWechat": buttonIconWechat,
        "buttonIconPartner": buttonIconWechat,
        "qrIcon": qrIcon,
        "liveIcon": liveIcon,
        "companyRoleIcon": companyRoleIcon,
        "buttonIconEmployees": buttonIconEmployees,
        "partnerBox": partnerBox,
        "partnerFont": partnerFont,
      };
    }
    return {"": ""};
  }
}
