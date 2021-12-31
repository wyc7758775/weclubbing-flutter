import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/cancel_merchant_controller.dart';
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
  final textController = TextEditingController();

  ///
  final _controller = Get.put(CancelMerchantController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        DSTouchable(
          onPress: () {
            DSDialog.show(
                titleText: "注销企业",
                messageText: "注销企业不可逆，请谨慎操作，注销后企业数据、企业相关内容将被清除！"
                    "注意：付费入驻企业注销后入驻时间将被取消，入驻费不予退回，且不可恢复！",
                onConfirm: () {
                  /// 直接调起支付
                  textController.text = "";
                  getCaptcha();
                });
          },
          child: SizedBox(
              height: 36, child: Text("企业注销", style: context.t12.light)),
        ),
      ],
    );
  }

  void getCaptcha() async {
    final result = await _controller.logoutMerchant();
    if (result) {
      showEnterCaptcha();
    }
  }

  void showEnterCaptcha() {
    DSDialog.show(
        titleText: "注销企业",
        contentWidget: getInput(),
        clickClose: false,
        onConfirm: () {
          ///
          final captcha = textController.text;
          if (captcha == "") {
            DSToast.show(text: "请输入验证码");
            showEnterCaptcha();
          } else {
            _controller.logoutFinal(captcha);
          }
        });
  }

  Widget getInput() {
    return Container(
      padding: const EdgeInsets.all(16),
      height: 80,
      width: 300,
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: const BorderRadius.all(Radius.circular(16.0))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            width: 100,
            child: TextField(
              controller: textController,
              maxLines: 1,
              maxLength: 20,
              textAlign: TextAlign.start,
              style: context.t14.normal,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.zero,
                hintText: "请输入验证码",
                counterText: '',
                hintStyle: context.t14.light,
                border: const OutlineInputBorder(
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (val) {
                ///
                code(val);
              },
            ),
          )
        ],
      ),
    );
  }
}
