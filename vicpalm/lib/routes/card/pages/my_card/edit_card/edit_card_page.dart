import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/edit_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic_info_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/business_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/festival_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/placard_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/video_part_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/customize_pop_ups_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/edit_card_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/27 14:27
/// 说明: 编辑名片
@GetXRouteGetPage(
  name: CardPageKeys.editCard,
  binding: EditCardBinding,
)
class EditCardPage extends GetView<EditCardController> {
  /// 设置控制器
  final _editCardController = Get.find<EditCardController>();

  /// 名片详情控制器
  final _otherCardDetailsController = Get.find<OtherCardDetailsController>();

  // /// 路由参数
  // final dynamic info = Get.arguments;

  ///
  BuildContext? context;

  /// 基础信息item
  Widget basicInfoItemView({
    String? title,
    String? hint,
    String? value,
    Function(String text)? onChange,
    bool? isShowBorder = true,
  }) {
    return Column(
      children: [
        DSFieldTheme(
          data: DSFieldThemeData(
            paddingHorizontal: 0,
          ),
          child: DSField(
            title: title,
            hint: hint,
            value: value,
            change: onChange,
          ),
        ),
        if (isShowBorder!)
          Container(
            width: MediaQuery.of(context!).size.width,
            height: 1,
            color: Colors.grey,
          ),
      ],
    );
  }

  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

  // final _outlineInputBorder = const UnderlineInputBorder(
  //   borderSide: BorderSide(
  //     color: Colors.red,
  //   ),
  // );

  /// 输入框item
  Widget inputItemView({
    String img = "assets/images/card/tempCard/icon_manager-head.png",
    String hint = "标签",
    String hintText = "请输入",
    bool isRequired = true,
    bool enabled = true,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    TextEditingController? controller,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: DSColors.borderColor,
          ),
        ),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(
              hint,
              style: const TextStyle(
                  // fontWeight: FontWeight.bold,
                  ),
            ),
          ),
          Expanded(
            child: TextField(
              controller: controller, //控制器
              enabled: enabled,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.black87,
              ), //文字大小、颜色
              maxLines: maxLines, //最多多少行
              minLines: 1, //最少多少行
              // maxLength: 30,
              textAlign: TextAlign.start,
              // textDirection: TextDirection.rtl,
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,

              decoration: InputDecoration(
                // hintTextDirection: TextDirection.rtl,
                hintText: hintText,
                hintStyle: const TextStyle(
                  fontSize: 14,
                ),
                fillColor: Colors.transparent, //背景颜色，必须结合filled: true,才有效
                filled: true, //重点，必须设置为true，fillColor才有效
                isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                contentPadding: const EdgeInsets.symmetric(
                  // horizontal: 8,
                  vertical: 12,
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
          ),
        ],
      ),
    );
  }

  /// 处理头像右边文字显示问题
  String handleAvatarShow() {
    String text = "(可替换)";
    if (_editCardController.avatarUploadInfo.state == 1) {
      text =
          "(上传进度: ${_editCardController.avatarUploadInfo.progress!.toStringAsFixed(1)} %)";
    } else if (_editCardController.avatarUploadInfo.state == 2) {
      text = "(上传失败, 将使用原旧头像)";
    } else {
      text = "(可替换)";
    }

    return text;
  }

  /// 基础信息
  Widget basicInfoView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(text: "基础信息"),
          Container(
            padding: const EdgeInsets.only(bottom: 5),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: DSColors.borderColor,
                ),
              ),
            ),
            child: Row(
              children: [
                SizedBox(
                  width: 60,
                  child: Text(
                    "头像",
                    style: TextStyle(
                      // fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: DSColors.black,
                    ),
                  ),
                ),
                DSTouchable(
                  onPress: () async {
                    showCupertinoModalPopup<dynamic>(
                      context: context!,
                      builder: (context) {
                        return CupertinoActionSheet(
                          actions: <Widget>[
                            CupertinoActionSheetAction(
                              onPressed: () async {
                                Navigator.of(context).pop();
                                final List<AssetEntity>? assets =
                                    await AssetPicker.pickAssets(
                                  context,
                                  maxAssets: 1,
                                );
                                if (assets != null) {
                                  _editCardController
                                      .createOssStsUploadWithFile(assets);
                                }
                              },
                              child: const Text('从相册选取'),
                              // isDefaultAction: true,
                            ),
                            CupertinoActionSheetAction(
                              onPressed: () async {
                                Navigator.of(context).pop();

                                final AssetEntity? entity =
                                    await CameraPicker.pickFromCamera(
                                  context,
                                );
                                final List<AssetEntity> listEntity = [];
                                if (entity != null) {
                                  listEntity.add(entity);

                                  if (listEntity.isNotEmpty) {
                                    // _liveRoomSettingsController
                                    //     .createOssStsUploadWithFile(listEntity);
                                  }
                                }
                              },
                              child: const Text('拍照'),
                              // isDestructiveAction: true,
                            ),
                          ],
                          cancelButton: CupertinoActionSheetAction(
                            onPressed: () {
                              Navigator.of(context).pop('cancel');
                            },
                            child: const Text('取消'),
                          ),
                        );
                      },
                    );
                  },
                  child: Obx(
                    () {
                      return _editCardController.avatar.isNotEmpty
                          ? Container(
                              margin: const EdgeInsets.only(
                                left: 20,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: DSColors.borderColor,
                                ),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(5),
                                child: DSImage.network(
                                  _editCardController.avatar,
                                  width: 30,
                                  height: 30,
                                  fit: BoxFit.fill,
                                ),
                              ),
                            )
                          : Container();
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Obx(() {
                    return Text(
                      handleAvatarShow(),
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          inputItemView(
            hint: "姓名",
            hintText: "请输入姓名",
            inputFormatters: <TextInputFormatter>[
              LengthLimitingTextInputFormatter(20),
            ],
            controller: _editCardController.basisInfo[0],
          ),
          inputItemView(
            hint: "职位",
            hintText: "请输入您的职位",
            enabled: false,
            controller: _editCardController.basisInfo[1],
          ),
          inputItemView(
            hint: "手机号码",
            hintText: "请输入手机号",
            keyboardType: TextInputType.phone,
            inputFormatters: <TextInputFormatter>[
              LengthLimitingTextInputFormatter(11),
              FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
            ],
            controller: _editCardController.basisInfo[2],
          ),
          inputItemView(
            hint: "微信",
            hintText: "选填 请输入微信号",
            inputFormatters: <TextInputFormatter>[
              // LengthLimitingTextInputFormatter(18),
              // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
              FilteringTextInputFormatter(
                RegExp("^[a-z0-9A-Z]+"),
                allow: true,
              ), //只允许输入数字，字母
            ],
            controller: _editCardController.basisInfo[3],
          ),
        ],
      ),
    );
  }

  /// 显示名片类型界面
  Widget handleShowView() {
    switch (_editCardController.info['type']) {
      case 'business':
        return const BusinessPartPage();
      case "festival":
        return const FestivalPartPage();
      case "video":
        return const VideoPartPage();
      case "placard":
        return const PlacardPartPage();
      default:
        return Container();
    }
  }

  /// 底部按钮展示
  Widget bottomBtnView([BuildContext? context]) {
    if (_editCardController.info["type"] == "business" ||
        _editCardController.info["type"] == "festival") {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingMd,
        ),
        child: Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  _editCardController.handleData().then((value) {
                    if (value) {
                      Get.back<dynamic>();
                      Get.back<dynamic>(result: "refresh");
                    }
                  });
                },
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  alignment: Alignment.center,
                  child: const Text(
                    "保存",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: DSCommonStyles.spacingMd,
            ),
            GestureDetector(
              onTap: () {
                _editCardController.handleData(type: "preview");
              },
              child: Container(
                height: 40,
                padding: EdgeInsets.symmetric(
                  horizontal: DSCommonStyles.spacingMd * 3,
                ),
                decoration: BoxDecoration(
                  color: DSColors.primaryColor.withAlpha(150),
                  borderRadius: BorderRadius.circular(100),
                ),
                alignment: Alignment.center,
                child: const Text(
                  "预览",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    } else if (_editCardController.info["type"] == "video" ||
        _editCardController.info["type"] == "placard") {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: DSCommonStyles.spacingSm,
        ),
        child: DSButtonTheme(
          data: DSButtonThemeData(
            buttonLargeSizeHeight: 40,
            buttonPrimaryTypeBackgroundColor: DSColors.blue,
            buttonPrimaryTypeTextColor: DSColors.white,
          ),
          child: DSButton(
            type: DSButtonType.primary,
            size: DSButtonSize.large,
            text: "保存并预览",
            mainAxisSize: MainAxisSize.max,
            onPress: () async {
              _editCardController.handleData().then((value) {
                if (value) {
                  Get.back<dynamic>();
                  Get.back<dynamic>(result: "refresh");
                }
              });
            },
          ),
        ),
      );
    }

    return const SizedBox();
  }

  @override
  Widget build(BuildContext context) {
    if (this.context == null) {
      this.context = context;
    }

    return PageWidget(
      // titleLabel: "${info['title'] ?? ''}名片编辑",
      titleLabel: "名片编辑",
      backgroundColor: DSColors.white,
      titleStyle: TextStyle(
        color: DSColors.black,
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      body: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // basicInfoView(),
                    const BasicInfoPartPage(),
                    handleShowView(),
                  ],
                ),
              ),
            ),
            bottomBtnView(context),
          ],
        ),
      ),
    );
  }
}
