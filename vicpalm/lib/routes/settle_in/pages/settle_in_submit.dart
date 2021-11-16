import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_fill.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_row.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
    name: SettlePageKeys.settleInSubmit,
    binding: SettleInBinding,
    middlewares: [MustSignIn])

///入驻提交页面
class SettleInSubmit extends StatefulWidget {
  /// 构造
  const SettleInSubmit({Key? key}) : super(key: key);

  @override
  _SettleInSubmitState createState() => _SettleInSubmitState();
}

class _SettleInSubmitState extends State<SettleInSubmit> {
  /// 初始化控制器
  final _controller = Get.find<SettleInController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final title = _controller.settleTitle;
    return PageWidget(
        titleLabel: title,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 12),
                    child: Column(
                      children: [],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  ///智能名片
  Widget get365() {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [],
      ),
    );
  }

  ///智能小店
  ///智能名片专业版
}
