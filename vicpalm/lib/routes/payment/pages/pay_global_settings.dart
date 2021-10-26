import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/payment/constants/page_keys.dart';

/// create by 韦斌 on 2021/10/25 14:28
/// 说明: 支付全局设置界面
@GetXRouteGetPage(
  name: PaymentKeys.payGlobalSettings,
)
class PayGlobalSettingsPage extends StatefulWidget {
  /// 构造函数
  const PayGlobalSettingsPage({Key? key}) : super(key: key);

  @override
  _PayGlobalSettingsPageState createState() => _PayGlobalSettingsPageState();
}

class _PayGlobalSettingsPageState extends State<PayGlobalSettingsPage> {
  /// 控制器
  final _payController = Get.put(PayController());

  /// 输入框控制器，一般用于获取文本、修改文本等
  final TextEditingController _inputController = TextEditingController();

  ///焦点节点，一般用于自动获取焦点，取消焦点以便隐藏键盘等
  final FocusNode _inputFocusNode = FocusNode();

  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    borderSide: BorderSide(
      color: Colors.grey,
    ),
  );

  Widget inputOrderView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(bottom: 12),
          child: Text("商品购买"),
        ),
        TextField(
          controller: _payController.testInputController, //控制器
          // style: TextStyle(
          //   fontSize: 14,
          //   color: Colors.black87,
          // ), //文字大小、颜色
          maxLines: 1, //最多多少行
          minLines: 1, //最少多少行
          inputFormatters: <TextInputFormatter>[
            LengthLimitingTextInputFormatter(12), // 限制输入字数
            FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
          ],
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: "商品测试订单号",
            fillColor: Colors.grey[50], //背景颜色，必须结合filled: true,才有效
            filled: true, //重点，必须设置为true，fillColor才有效
            isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 10,
            ), //内容内边距，影响高度
            border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
            focusedBorder: _outlineInputBorder,
            enabledBorder: _outlineInputBorder,
            disabledBorder: _outlineInputBorder,
            focusedErrorBorder: _outlineInputBorder,
            errorBorder: _outlineInputBorder,
          ),
          onChanged: (value) {},
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "支付设置",
      body: Container(
        color: Colors.transparent,
        child: Column(
          children: [
            Obx(() {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: DSColors.color_E5,
                    ),
                  ),
                ),
                child: SwitchListTile(
                  title: const Text('是否免支付'),
                  value: Get.find<UserController>().payOff,
                  onChanged: (value) {
                    Get.find<UserController>().payOff = value;
                  },
                ),
              );
            }),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: inputOrderView(),
            ),
          ],
        ),
      ),
    );
  }
}
