import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/settle_in_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/settle_key.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/settle_in_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_fill.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_row.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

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

  //

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final title = _controller.settleTitle;
    final merchantType = _controller.chooseItem.merchantType ?? "merchant";
    return PageWidget(
        titleLabel: title,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    child: Column(
                      children: [
                        getTitleImage(),
                        if (merchantType == SettleTypeKeys.personal365)
                          get365(),
                        if (merchantType == SettleTypeKeys.personal365store)
                          get365store(),
                        if (merchantType == SettleTypeKeys.merchant)
                          getMerchant(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  ///入驻图片
  Widget getTitleImage() {
    final merchantType = _controller.chooseItem.merchantType ?? "";
    return Container(
        padding: EdgeInsets.zero,
        child: Row(
          children: [
            if (merchantType != "")
              DSImage.network(
                  "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                      merchantType +
                      "/flow.png",
                  width: 359,
                  height: 176),
          ],
        ));
  }

  ///按钮图片
  Widget getButtonImage() {
    final merchantType = _controller.chooseItem.merchantType ?? "";
    return Container(
        padding: EdgeInsets.zero,
        child: Row(
          children: [
            if (merchantType != "")
              DSImage.network(
                  "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                      merchantType +
                      "/btn.png",
                  width: 343,
                  height: 44),
          ],
        ));
  }

  ///智能名片
  Widget get365() {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          SizedBox(
            height: 50,
            child: Row(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    DSImage.asset("assets/images/settlein/icon_head.png",
                        width: 18, height: 18),
                    const SizedBox(width: 13),
                    SizedBox(
                      width: 100,
                      child: Text(
                        "头像11",
                        style: context.t16.normal,
                      ),
                    )
                  ],
                ),
                const Expanded(child: SizedBox()),
                // Row(
                //   children: [
                //     Text('上传头像11', style: context.t12.normal),
                //     SizedBox(
                //       width: 33,
                //       height: 33,
                //       child: DSFilePicker(
                //         cellWidth: 33,
                //         fileList: _controller.headImg.value == ""
                //             ? []
                //             : [_controller.headImg.value],
                //         callBack: (value) {
                //           if (value.isNotEmpty && value[0].url != null) {
                //             _controller.headImg.value = value[0].url!;
                //           }
                //         },
                //         delBack: ({required int index, required String path}) {
                //           _controller.headImg.value = "";
                //         },
                //         addBuilder:
                //             (BuildContext context, Size size, Function action) {
                //           return DSTouchable(
                //             onPress: () {
                //               action();
                //             },
                //             child: Icon(
                //               Icons.image_outlined,
                //               size: 33,
                //               color: DSColors.black9,
                //             ),
                //           );
                //         },
                //       ),
                //     )
                //   ],
                // )
              ],
            ),
          ),
          ImageRightLeftFill(
            textController: _controller.nickNameController,
          )
        ],
      ),
    );
  }

  ///智能小店
  Widget get365store() {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ImageRightLeftFill(
            textController: _controller.nickNameController,
          )
        ],
      ),
    );
  }

  ///普通企业入驻
  Widget getMerchant() {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ImageRightLeftFill(
            textController: _controller.nickNameController,
          )
        ],
      ),
    );
  }

  ///普通企业入驻
  Widget getOfficial() {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          ImageRightLeftFill(
            textController: _controller.nickNameController,
          )
        ],
      ),
    );
  }
}
