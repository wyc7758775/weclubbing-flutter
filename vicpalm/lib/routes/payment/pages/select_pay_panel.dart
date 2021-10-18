import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/10/18 14:32
/// 说明: 选择支付面板
class SelectPayPanel extends StatefulWidget {
  /// 构造函数
  const SelectPayPanel({Key? key}) : super(key: key);

  @override
  _SelectPayPanelState createState() => _SelectPayPanelState();
}

class _SelectPayPanelState extends State<SelectPayPanel> {
  /// 控制器
  final _payController = Get.put(PayController());

  /// 银行卡列表item
  Widget bankItem({
    String? leftIcon,
    String? text,
    IconData rightIcon = Icons.add,
  }) {
    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.symmetric(vertical: DSCommonStyles.spacingXs),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: [
                if (leftIcon != null)
                  DSImage.asset(
                    leftIcon,
                    width: 20,
                  ),
                SizedBox(
                  width: DSCommonStyles.spacingXs,
                ),
                Flexible(
                  child: Text(
                    text ?? "--",
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            rightIcon,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.height,
      color: DSColors.white,
      padding: EdgeInsets.only(
        left: DSCommonStyles.spacingSm,
        right: DSCommonStyles.spacingSm,
        bottom: MediaQuery.of(context).padding.bottom,
      ),
      child: Column(
        children: [
          Container(
            height: 45,
            alignment: Alignment.center,
            child: const Text("请选择支付方式"),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  bankItem(
                    leftIcon: "assets/images/wallet/WeChat.png",
                    text: "微信支付",
                    rightIcon: Icons.radio_button_checked,
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    height: 1,
                    color: DSColors.color_E5,
                  ),
                  SizedBox(
                    height: 45,
                    child: Row(
                      children: [
                        DSImage.asset(
                          "assets/images/wallet/cardPay.png",
                          width: 20,
                        ),
                        SizedBox(
                          width: DSCommonStyles.spacingXs,
                        ),
                        const Text("银行卡支付"),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.only(left: DSCommonStyles.spcingLg),
                    child: Column(
                      children: [
                        bankItem(
                          leftIcon:
                              "assets/images/wallet/bankCard/icon/default.png",
                          text: "中国邮政储蓄银行",
                          rightIcon: Icons.radio_button_unchecked_outlined,
                        ),
                        bankItem(
                          leftIcon:
                              "assets/images/wallet/bankCard/icon/default.png",
                          text: "中国邮政储蓄银行",
                          rightIcon: Icons.radio_button_unchecked_outlined,
                        ),
                        bankItem(
                          leftIcon: "assets/images/wallet/addCards.png",
                          text: "添加银行卡",
                          rightIcon: Icons.add,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
