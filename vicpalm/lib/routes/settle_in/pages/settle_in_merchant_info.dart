import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/Info_modify_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/controllers/info_modify_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_fill.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/image_right_left_row.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/quick_map_address.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/settle_in/bindings/Info_modify_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

@GetXRouteGetPage(
    name: SettlePageKeys.settleInInfo,
    binding: InfoModifyBinding,
    middlewares: [MustSignIn])

///企业信息修改页面
class SettleInMerchantInfo extends StatefulWidget {
  /// 构造
  const SettleInMerchantInfo({Key? key}) : super(key: key);

  @override
  _SettleInMerchantInfoState createState() => _SettleInMerchantInfoState();
}

class _SettleInMerchantInfoState extends State<SettleInMerchantInfo> {
  /// 初始化控制器
  final _controller = Get.find<InfoModifyController>();
  final _userController = Get.find<UserController>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final merchantType = _userController.merchantInfo.merchantType ?? "";
    return PageWidget(
        titleLabel: "企业填写",
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Container(
                    decoration: BoxDecoration(color: context.color_f1f2f5),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    child: Column(
                      children: [
                        getMerchantType(),
                        const SizedBox(
                          height: 12,
                        ),
                        getHeadImg(),
                        const SizedBox(
                          height: 12,
                        ),
                        getMerchant(merchantType),
                        const SizedBox(
                          height: 12,
                        ),
                        const QuickMapAddress(),
                        const SizedBox(
                          height: 12,
                        ),
                        getButtonImage(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  ///按钮图片
  Widget getButtonImage() {
    return Container(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: Row(
          children: [
            DSTouchable(
                onPress: () {
                  //提交
                },
                child: const SizedBox(width: 343, height: 44)),
          ],
        ));
  }

  ///普通企业
  Widget getMerchant(String type) {
    return Container(
      padding: EdgeInsets.zero,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: context.color_ffffff,
                borderRadius: const BorderRadius.all(
                  Radius.circular(12),
                )),
            child: Column(
              children: [
                Obx(() {
                  return ImageRightLeftRow(
                    imagePath: "assets/images/settlein/icon_name.png",
                    leftText: "企业名称",
                    leftStyle: context.t16.normal,
                    arrowRight: true,
                    rightText: _controller.merchantName.value,
                    rightStyle: context.t12.light,
                    arrowPress: () {
                      Get.toNamed<dynamic>(SettlePageKeys.inputMerchantName,
                              parameters: {
                            "name": _controller.merchantName.value,
                            "shortName": _controller.merchantShortName.value,
                          })!
                          .then((dynamic value) {
                        ///
                        if (value != null && value["name"] != null) {
                          _controller.merchantShortName.value =
                              value["shortName"] as String;
                          _controller.merchantName.value =
                              value["name"] as String;
                        }
                      });
                    },
                  );
                }),
                Obx(() {
                  return ImageRightLeftRow(
                    imagePath: "assets/images/settlein/icon_name.png",
                    leftText: "企业分类",
                    leftStyle: context.t16.normal,
                    rightText: _controller.tagName.value,
                    rightStyle: context.t12.light,
                    arrowRight: true,
                    arrowPress: () {
                      Get.toNamed<dynamic>(
                        GoodsManagePageKeys.businessIndustry,
                      )!
                          .then((dynamic value) {
                        if (value != null &&
                            value.code != null &&
                            value.name != null) {
                          String tagCode = value.code as String;

                          ///重新赋值
                          _controller.tagName.value = value.name as String;
                          _controller.tagList.clear();
                          _controller.tagList.add(tagCode);
                        }
                      });
                    },
                  );
                }),
                ImageRightLeftFill(
                  imagePath: "assets/images/settlein/icon_name.png",
                  leftText: "联系方式",
                  textInputType: TextInputType.phone,
                  leftStyle: context.t16.normal,
                  hintStyle: context.t12.light,
                  hintText: "请输入电话",
                  textController: _controller.phoneController,
                )
              ],
            ),
          ),
          const SizedBox(
            height: 12,
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: context.color_ffffff,
                borderRadius: const BorderRadius.all(
                  Radius.circular(12),
                )),
            child: Column(
              children: [
                ImageRightLeftFill(
                  imagePath: "assets/images/settlein/icon_name.png",
                  leftText: "负责人姓名",
                  leftStyle: context.t16.normal,
                  hintStyle: context.t12.light,
                  hintText: "负责人姓名",
                  textController: _controller.inChargeController,
                ),
                ImageRightLeftFill(
                  imagePath: "assets/images/settlein/icon_name.png",
                  leftText: "负责人电话",
                  leftStyle: context.t16.normal,
                  hintStyle: context.t12.light,
                  textInputType: TextInputType.phone,
                  hintText: "绑定的手机",
                  textController: _controller.inChargePhoneController,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  ///选择企业类型
  Widget getMerchantType() {
    return Obx(() {
      String typeName =
          _controller.chooseType.value == "merchant" ? "企业入驻" : '个人入驻';
      return Container(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            Container(
              padding:
                  const EdgeInsets.only(top: 8, bottom: 8, right: 16, left: 16),
              decoration: BoxDecoration(
                  color: context.color_ffffff,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(12),
                  )),
              child: Column(
                children: [
                  ImageRightLeftRow(
                    imagePath: "assets/images/settlein/icon_name.png",
                    leftText: "企业类型",
                    leftStyle: context.t16.normal,
                    rightText: typeName,
                    rightStyle: context.t12.light,
                    arrowRight: true,
                    warnText: "名片不得啊",
                    arrowPress: () {
                      Get.toNamed<dynamic>(
                        GoodsManagePageKeys.businessIndustry,
                      )!
                          .then((dynamic value) {});
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  ///选择企业类型
  Widget getHeadImg() {
    return Obx(() {
      String typeName =
          _controller.chooseType.value == "merchant" ? "企业入驻" : '个人入驻';
      return Container(
        padding: EdgeInsets.zero,
        child: Column(
          children: [
            Container(
              padding:
                  const EdgeInsets.only(top: 8, bottom: 8, right: 16, left: 16),
              decoration: BoxDecoration(
                  color: context.color_ffffff,
                  borderRadius: const BorderRadius.all(
                    Radius.circular(12),
                  )),
              child: Column(
                children: [
                  ImageRightLeftRow(
                    imagePath: "assets/images/settlein/icon_name.png",
                    leftText: "企业头像",
                    leftStyle: context.t16.normal,
                    rightText: typeName,
                    rightStyle: context.t12.light,
                    arrowRight: true,
                    examineStatus: true,
                    arrowPress: () {
                      Get.toNamed<dynamic>(
                        GoodsManagePageKeys.businessIndustry,
                      )!
                          .then((dynamic value) {});
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
