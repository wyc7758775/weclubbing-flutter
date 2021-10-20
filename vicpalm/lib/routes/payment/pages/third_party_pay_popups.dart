import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/customize_pop_ups_page.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/pages/select_pay_panel.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/10/18 17:29
/// 说明: 第三方支付弹窗
class ThirdPartyPayPopups extends StatefulWidget {
  /// 构造函数
  const ThirdPartyPayPopups({Key? key}) : super(key: key);

  @override
  _ThirdPartyPayPopupsState createState() => _ThirdPartyPayPopupsState();
}

class _ThirdPartyPayPopupsState extends State<ThirdPartyPayPopups> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DSTouchable(
      onPress: () {
        CustomizePopUpsPage.popUps(
          builder: (DSOverlayFutureFunc cancel) {
            return SafeArea(
              bottom: false,
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(10),
                  topRight: Radius.circular(10),
                ),
                child: SizedBox(
                  height: MediaQuery.of(context).size.height / 1.5,
                  child: SelectPayPanel(
                    cancel: cancel,
                  ),
                ),
              ),
            );
          },
        );
      },
      child: Container(
        height: 45,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: DSColors.color_E5,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
                child: DSText(
              data: "支付方式",
              style: TextStyle(fontSize: 14, color: DSColors.black),
            )),
            DSIcon(
              icon: DSIcons.wechat,
              color: DSColors.green,
              size: 20,
            ),
            const SizedBox(
              width: 8,
            ),
            DSText(
              data: "微信支付",
              style: TextStyle(fontSize: 14, color: DSColors.black),
            ),
            Icon(
              Icons.keyboard_arrow_right,
              size: 20,
              color: DSColors.black6,
            )
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
