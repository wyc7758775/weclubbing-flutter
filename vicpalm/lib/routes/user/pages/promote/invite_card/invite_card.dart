import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/festival/translate_container_page.dart';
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
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(
          color: Colors.black, //修改颜色
        ),
        title: DSText(
          data: "邀请开通名片",
          style: TextStyle(
            color: DSColors.black,
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
        ),
        centerTitle: true,
        actions: [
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
            child: const Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(
                Icons.ios_share,
                color: Colors.blue,
                size: 20,
              ),
            ),
          )
        ],
      ),
      body: Column(
        children: [
          // Container(color: Colors.blue, child: const MerchantMap()),
          // Padding(
          //   padding: const EdgeInsets.all(8.0),
          //   // child: SmsPopupPage(),
          // ),
        ],
      ),
    );
  }
}
