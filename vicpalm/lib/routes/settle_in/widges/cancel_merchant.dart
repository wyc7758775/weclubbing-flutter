import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///注销企业
class CancerMerchant extends StatefulWidget {
  ///
  const CancerMerchant({
    Key? key,
  }) : super(key: key);

  @override
  _CancerMerchant createState() => _CancerMerchant();
}

class _CancerMerchant extends State<CancerMerchant> {
  final code = "".obs;

  ///
  final _userController = Get.find<UserController>();
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DSTouchable(
          onPress: () {
            DSDialog.show(
                titleText: "注销企业",
                messageText: "注销企业不可逆，请谨慎操作，注销后企业数据、企业相关内容将被清除！"
                    "注意：付费入驻企业注销后入驻时间将被取消，入驻费不予退回，且不可恢复！",
                onConfirm: () {
                  /// 直接调起支付
                });
          },
          child: SizedBox(
              height: 36, child: Text("企业注销", style: context.t12.light)),
        ),
      ],
    );
  }
}
