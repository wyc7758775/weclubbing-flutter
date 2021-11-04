import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/translate_container_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/customize_pop_ups_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/merchant_map.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/sms_popup_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/sms_popup_page.dart';
import 'package:com_weclubbing_vicpalm/routes/third_party_pay/page/select_pay_panel.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/8/19 15:02
/// 说明: 邀请名片
@GetXRouteGetPage(
  name: UserPageKeys.inviteCardPage,
)
class InviteCardPage extends StatefulWidget {
  /// 构造函数
  const InviteCardPage({Key? key}) : super(key: key);

  @override
  _InviteCardPageState createState() => _InviteCardPageState();
}

class _InviteCardPageState extends State<InviteCardPage> {
  ///用户控制器
  final _userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    // return Scaffold(
    //   backgroundColor: const Color(0xFFF8F8F8),
    //   appBar: AppBar(
    //     elevation: 0.0,
    //     backgroundColor: Colors.white,
    //     iconTheme: const IconThemeData(
    //       color: Colors.black, //修改颜色
    //     ),
    //     title: DSText(
    //       data: "邀请开通名片",
    //       style: TextStyle(
    //         color: DSColors.black,
    //         fontSize: 16,
    //         fontWeight: FontWeight.normal,
    //       ),
    //     ),
    //     centerTitle: true,
    //     actions: [
    //       GestureDetector(
    //         onTap: () {
    //           // SmsPopup.show(
    //           //   data: SmsPopupModel(
    //           //     orderType: "orderType",
    //           //     orderCode: "orderCode",
    //           //     payerCardNo: "bankcardData.idCard!",
    //           //     payerName: "bankcardData.name!",
    //           //     payerBankCardNo: "bankcardData.bankCard!",
    //           //     payerMobile: "bankcardData.phone!",
    //           //     bankName: "bankName",
    //           //     amount: "item.amount!",
    //           //     icon: " bankIcon",
    //           //   ),
    //           //   result: (value) {},
    //           // );
    //         },
    //         child: Padding(
    //           padding: EdgeInsets.only(right: 16),
    //           child: Icon(
    //             Icons.ios_share,
    //             color: DSColors.primaryColor,
    //             size: 20,
    //           ),
    //         ),
    //       )
    //     ],
    //   ),
    //   body: Column(
    //     children: [
    //       DSImage.asset(
    //         "",
    //         width: MediaQuery.of(context).size.width,
    //         height: MediaQuery.of(context).size.height,
    //       ),
    //     ],
    //   ),
    // );
    return PageWidget(
        titleLabel: "邀请开通名片",
        action: [
          GestureDetector(
            onTap: () {
              // SmsPopup.show(
              //   data: SmsPopupModel(
              //     orderType: "orderType",
              //     orderCode: "orderCode",
              //     payerCardNo: "bankcardData.idCard!",
              //     payerName: "bankcardData.name!",
              //     payerBankCardNo: "bankcardData.bankCard!",
              //     payerMobile: "bankcardData.phone!",
              //     bankName: "bankName",
              //     amount: "item.amount!",
              //     icon: " bankIcon",
              //   ),
              //   result: (value) {},
              // );
            },
            child: Icon(
              Icons.ios_share,
              color: DSColors.black,
              size: 20,
            ),
          )
        ],
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            DSImage.asset(
              "assets/images/user/promote/invite365.png",
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.bottom,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: EdgeInsets.only(
                left: DSCommonStyles.spacingXs * 3,
                right: DSCommonStyles.spacingXs * 3,
                bottom: DSCommonStyles.spacingSm +
                    MediaQuery.of(context).padding.bottom,
              ),
              child: Row(
                children: [
                  DSTouchable(
                    onPress: () {
                      print('print 11:37: }');
                    },
                    child: DSImage.network(
                      CardCommon.imgUrlOne,
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: DSTouchable(
                      onLongPress: () {
                        CustomizePopUpsPage.popUps(
                          builder: (DSOverlayFutureFunc cancel) {
                            return SafeArea(
                              bottom: false,
                              child: ClipRRect(
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(10),
                                  topRight: Radius.circular(10),
                                ),
                                child: Container(
                                  width: MediaQuery.of(context).size.width,
                                  height: 180,
                                  color: Colors.white,
                                  child: Column(
                                    children: [
                                      Container(
                                        height: 48,
                                        color: Colors.transparent,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const Icon(
                                              Icons.close,
                                              color: Colors.transparent,
                                            ),
                                            const Text("分享至"),
                                            DSTouchable(
                                              onPress: () async {
                                                await cancel();
                                              },
                                              child: Container(
                                                width: 48,
                                                height: 48,
                                                child: Icon(
                                                  Icons.close,
                                                  color: DSColors.black,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Container(
                        height: 49,
                        width: MediaQuery.of(context).size.width,
                        // color: Colors.orange,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Text(
                                "${_userController.userInfo.name} 邀请您开通智能名片",
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: DSColors.black,
                                ),
                              ),
                            ),
                            Text(
                              "长按识别图中二维码申请名片",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 11,
                                color: DSColors.color_767676,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ));
  }
}
