import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/constants_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/controllers/controller.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/models/agreement_management_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_esign/flutter_esign.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:weclubbing_design/widgets/action_sheet/action_sheet.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';

export 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';

/// 协议详情
@GetXRouteGetPage(name: EsignPageKeys.protocolDetail)
class EsignProtocolDetails extends StatefulWidget {
  ///
  const EsignProtocolDetails({Key? key}) : super(key: key);

  @override
  State<EsignProtocolDetails> createState() => _EsignProtocolDetailsState();
}

class _EsignProtocolDetailsState extends State<EsignProtocolDetails> {
  /// 控制器
  final controller = Get.find<EsignController>();

  /// 协议数据
  late AgreementListItem protocolData;

  /// 签约链接
  String? signUrl;

  ///
  @override
  void initState() {
    super.initState();
    final dynamic protocolDataParams = Get.arguments['protocolData'];
    protocolData = protocolDataParams as AgreementListItem;
    controller.getSignUrl(protocolData).then((value) {
      if (value != null) {
        signUrl = value;
      }
    });
  }

  ///
  @override
  void dispose() {
    super.dispose();
  }

  ///跳转填写签约信息
  void onPressSignType(int signIde) {
    final Map<String, dynamic> params = <String, dynamic>{};
    params['protocolData'] = protocolData;
    params['signIde'] = signIde;
    Get.toNamed<dynamic>(EsignPageKeys.agreementSubmit, arguments: params);
  }

  /// 下载/分享协议
  void downLoadFile() {}

  ///跳转填写签约信息
  void goSign(BuildContext context) {
    // 弹窗选择协议类型
    if (protocolData.allowSignIde == 0) {
      DSActionSheet.show(
          cancelText: '取消',
          fullWidth: true,
          child: getProtocolTypeSelect(context));
    } else if (protocolData.allowSignIde == 1) {
      onPressSignType(EsignConstantsKeys.person);
    } else if (protocolData.allowSignIde == 2) {
      onPressSignType(EsignConstantsKeys.company);
    }
  }

  /// 按钮点击
  Future<void> btnOnPress(BuildContext context) async {
    if (protocolData.signStatus == 0 ||
        protocolData.signStatus == 3 ||
        protocolData.signStatus == 5) {
      //待签约/完善 升级签约 重新签约
      goSign(context);
    } else if (protocolData.signStatus == 1) {
      //已签约
      downLoadFile();
    } else if (protocolData.signStatus == 6) {
      //审核中
      Get.toNamed<dynamic>(EsignPageKeys.underreview);
    } else if (protocolData.signStatus == 2) {
      //审核失败
      goSign(context);
    } else if (protocolData.signStatus == 7) {
      //可签约
      //跳转第三方签约
      if (signUrl != null && signUrl!.isNotEmpty) {
        final Map<String, String> params = <String, String>{};
        params['signUrl'] = signUrl!;
        // await FlutterEsign.init(
        //   '0e6e77f52bb90be2f39b09c6e2db8f48',
        //   'SZycFqWG5Db7BuqB6llRnYHhatc4HBVdPoeeUodYZCD12JbpHSInIASVoQmsF72Ya3AV8SIx3utld/mn0Jw+npsKT+o6ee1IvRKJlCAbzL8auJs8oQozxSFGE+9EslddXRl2B7s+6XddD18jlAME8BGU1H1viPQHLH6c/Rjc7KAH07NkkczzufbZdmhqLN/TaJeby3b84SyDJXnqZt89x/f7/FTwhFoCfwx0ed0yvP4hQRDWmibWDfgu7aaGSFj99aAe7BXAIkPnoU15ymKm3BLU49m5cOI1y0y/U3ivR7paCjs7Izu4+eUzvTu5AUleCt/MbAZB4TXssyb8Sau77knESjWmwMSYTej6SRKg42qlwU4iV1iEom4T4sVp57hydX3Ww3b958dnHIgkxTluol201rnoXJZIAcOAFQKkPEEMwkRka8KOR2mMC7+GcpgqFP7eplgFghrtU8ibTlI8KsL5BW48BTfjEt0gfsVrWdr26N7u5ESTsgvkDS/5Wjnrutk1CgOHUYNrXW6zFJORkVTxvFpihtxQLnGCB6YRYkfcvHiABZFCHcxRzkhCm/bFHejUCbkWDeqNyUX0LWQkry8g2yhSuXt3j/DdVd41FFRaDTZXiITItppv8iXmZD2XBbGWhYFOLLPev3zhyrtcBvtgGOBb59Ma1VquK2HscfUQjqlqe/HOrJx0XO2Sel+wiHH3iNMHOj/F528Xhkoi9+3o7zvttDa+fYv/QIv8a5kdg+EMq74etstgOwO1YUut',
        // );
        await FlutterEsign.sign(signUrl!);
        // Get.toNamed<dynamic>(EsignPageKeys.htmlContent, arguments: params);
      } else {
        DSToast.show(text: '签署链接获取中');
      }
    }
  }

  /// 协议类型选择面板
  Widget getProtocolTypeSelect(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 12),
        Text(
          "请选择身份",
          style: TextStyle(color: DSColors.black3, fontSize: 17),
        ),
        SizedBox(
          height: 107,
          child: Center(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: DSTouchable(
                    onPress: () {
                      onPressSignType(EsignConstantsKeys.company);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        DSImage.asset("assets/images/e_sign/company.png",
                            width: 40, height: 40),
                        const SizedBox(height: 9),
                        Text(
                          "企业身份",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: DSTouchable(
                    onPress: () {
                      onPressSignType(EsignConstantsKeys.person);
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        DSImage.asset("assets/images/e_sign/person.png",
                            width: 40, height: 40),
                        const SizedBox(height: 9),
                        Text(
                          "个人身份",
                          style:
                              TextStyle(color: DSColors.black3, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
          title: Text("协议详情",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Stack(children: [
        Column(children: [
          Expanded(
            child: WebView(
              initialUrl: protocolData.contractUrl,
            ),
          ),
        ]),
        if (protocolData.signStatus != null &&
            protocolData.signStatus! >= 0 &&
            protocolData.signStatus != 4)
          Positioned(
            left: 16,
            bottom: 20,
            width: 343,
            child: DSButton(
              text: protocolData.tip ?? "",
              mainAxisSize: MainAxisSize.max,
              size: DSButtonSize.large,
              type: DSButtonType.primary,
              onPress: () {
                btnOnPress(context);
              },
            ),
          ),
      ]),
    );
  }
}
