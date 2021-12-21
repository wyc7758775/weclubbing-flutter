import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart' as base;
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/edit_temporary_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/edit_temporary_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/addr_popup_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/edit_temporary_card_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/11/12 15:00
/// 说明: 编辑临时名片
@GetXRouteGetPage(
  name: CardPageKeys.editTemporaryCard,
  binding: EditTemporaryCardBinding,
)
class EditTemporaryCard extends StatefulWidget {
  /// 编辑临时名片
  const EditTemporaryCard({Key? key}) : super(key: key);

  @override
  _EditTemporaryCardState createState() => _EditTemporaryCardState();
}

class _EditTemporaryCardState extends State<EditTemporaryCard> {
  /// 控制器
  final _editController = Get.find<EditTemporaryCardController>();

  ///  页面类型,card,名片详情,edit,编辑
  final type = "".obs;

  /// 经纬度
  final lat = 0.0.obs, lng = 0.0.obs;

  @override
  void initState() {
    super.initState();
    if (Get.arguments["type"] != null) {
      type(Get.arguments["type"]! as String);
    }
  }

  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

  /// 输入框item
  Widget inputItemView({
    String img = "assets/images/card/tempCard/icon_manager-head.png",
    String hint = "标签",
    bool isRequired = true,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    TextEditingController? controller,
  }) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide.none,
        ),
      ),
      child: Row(
        children: [
          Image.asset(
            img,
            width: 20,
            height: 20,
          ),
          SizedBox(
            width: DSCommonStyles.spacingSm,
          ),
          Text(
            hint,
            style: const TextStyle(),
          ),
          if (isRequired)
            const Text(
              "*",
              style: TextStyle(
                color: Colors.red,
              ),
            ),
          const SizedBox(
            width: 12,
          ),
          Expanded(
            child: TextField(
              controller: controller, //控制器
              // style: TextStyle(
              //   fontSize: 14,
              //   color: Colors.black87,
              // ), //文字大小、颜色
              maxLines: maxLines, //最多多少行
              minLines: 1, //最少多少行
              textAlign: TextAlign.start,
              textDirection: TextDirection.rtl,
              keyboardType: keyboardType,
              inputFormatters: inputFormatters,

              decoration: InputDecoration(
                hintTextDirection: TextDirection.rtl,
                hintText: "请输入",
                hintStyle: const TextStyle(
                  fontSize: 14,
                ),
                fillColor: Colors.transparent, //背景颜色，必须结合filled: true,才有效
                filled: true, //重点，必须设置为true，fillColor才有效
                isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                contentPadding: const EdgeInsets.symmetric(
                  // horizontal: 8,
                  vertical: 10,
                ), //内容内边距，影响高度
                border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                focusedBorder: _outlineInputBorder,
                enabledBorder: _outlineInputBorder,
                disabledBorder: _outlineInputBorder,
                focusedErrorBorder: _outlineInputBorder,
                errorBorder: _outlineInputBorder,
              ),
              onChanged: (value) {
                _editController.addAddr = value;
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 地图
  Widget getMap(BuildContext context) {
    return Obx(() {
      final set = <Marker>{};
      if (lat.value > 0 && lng.value > 0) {
        set.add(
          Marker(
            position: base.LatLng(lat.value, lng.value),
          ),
        );
      }
      return SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height / 8,
        child: AMapWidget(
          apiKey: AppConfig.aMapKey,
          privacyStatement: const base.AMapPrivacyStatement(
              hasAgree: true, hasContains: true, hasShow: true),
          // onMapCreated: onMapCreated,
          // onCameraMoveEnd: _onCameraMoveEnd,
          // onCameraMove: _onCameraMove,
          markers: set,
        ),
      );
    });
  }

  /// 处理头像右边文字显示问题
  String handleAvatarShow() {
    String text = "(可替换)";
    if (_editController.headImgOssInfo.state == 1) {
      text =
          "(上传进度: ${_editController.headImgOssInfo.progress!.toStringAsFixed(1)} %)";
    } else if (_editController.headImgOssInfo.state == 2) {
      text = "(上传失败, 将使用原旧头像)";
    } else {
      text = "(可替换)";
    }

    return text;
  }

  /// 添加地址
  Widget addAddr() {
    return Column(
      children: [
        Container(
          height: 36,
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: DSColors.red,
              ),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/card/tempCard/icon_manager-head.png",
                      width: 20,
                      height: 20,
                    ),
                    SizedBox(
                      width: DSCommonStyles.spacingSm,
                    ),
                    const Text(
                      "公司地址",
                      style: TextStyle(),
                    ),
                    const Text(
                      "*",
                      style: TextStyle(
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: DSCommonStyles.spacingSm,
        ),
        DSTouchable(
          onPress: () {
            Get.toNamed<dynamic>(AddressPageKeys.locationPicker)!
                .then((dynamic value) async {
              // final list = _editAddressController.allCity;
              if (value != null) {
                value = value as AmapPoisPois;

                if ((value.location ?? "").isNotEmpty) {
                  final locations = value.location!.split(",");

                  if (locations[0].isNotEmpty && locations[1].isNotEmpty) {
                    lat(double.parse(locations[0]));
                    lng(double.parse(locations[1]));
                  }
                }

                _editController.pname(value.pname);
                _editController.cityname(value.cityname);
                _editController.adname(value.adname);
                _editController.addAddr = value.address ?? "";
              }
            });
          },
          child: Row(
            children: [
              const SizedBox(
                width: 34,
              ),
              Expanded(
                child: Obx(() {
                  return Text(
                    "${_editController.pname.value}${_editController.cityname.value}${_editController.adname.value}",
                    style: TextStyle(
                      color: DSColors.black,
                    ),
                  );
                }),
              ),
              Container(
                width: 1,
                height: 10,
                color: DSColors.borderColor,
              ),
              Icon(
                Icons.place,
                color: DSColors.red,
              ),
            ],
          ),
        ),
        SizedBox(
          height: DSCommonStyles.spacingSm,
        ),
        DSTouchable(
          onPress: () {
            // AddrPopup.show();
          },
          child: Row(
            children: [
              const SizedBox(
                width: 34,
              ),
              Text(
                "详细地址 : ",
                style: TextStyle(
                  color: DSColors.black,
                ),
              ),
              Expanded(
                child: Obx(() {
                  return Text(
                    _editController.addAddr,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 3,
                    style: TextStyle(
                      color: DSColors.black,
                    ),
                  );
                }),
              ),
              Container(
                width: 1,
                height: 10,
                color: DSColors.borderColor,
              ),
              Icon(
                Icons.drive_file_rename_outline,
                color: DSColors.black,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            left: 34,
            top: DSCommonStyles.spacingSm,
          ),
          child: getMap(context),
        ),
      ],
    );
  }

  /// 添加地址
  Widget addCompanyAddr() {
    if (type.value == "edit") {
      return inputItemView(
        img: "assets/images/card/tempCard/icon_position_1.png",
        hint: "公司地址",
        maxLines: 2,
        controller: _editController.companyInfo[2],
      );
    }

    if (type.value == "add") {
      return addAddr();
    }

    return Container();
  }

  /// 处理提交按钮
  Widget btnView() {
    if (type.value == "edit") {
      return DSTouchable(
        onPress: () {
          FocusScope.of(context).requestFocus(FocusNode());
          _editController.verify(type: "edit");
          // _editController.updateTemporaryClerks();
        },
        child: Container(
          height: 48,
          margin: EdgeInsets.only(
            left: DSCommonStyles.spacingSm,
            // top: DSCommonStyles.spacingSm,
            right: DSCommonStyles.spacingSm,
          ),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: DSColors.primaryColor,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            "确认提交",
            style: TextStyle(
              color: DSColors.white,
            ),
          ),
        ),
      );
    }

    if (type.value == "add") {
      return Container(
        height: 48,
        padding: EdgeInsets.only(
          left: DSCommonStyles.spacingSm,
          // top: DSCommonStyles.spacingSm,
          right: DSCommonStyles.spacingSm,
        ),
        child: Row(
          children: [
            Expanded(
              child: DSTouchable(
                onPress: () {},
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: DSColors.white,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    "重新拍照",
                    style: TextStyle(
                      color: DSColors.black,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: DSCommonStyles.spacingSm,
            ),
            Expanded(
              child: DSTouchable(
                onPress: () {
                  _editController.verify(type: "add");
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Text(
                    "保存并分享",
                    style: TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "临时名片编辑",
      isTouchHideInput: false,
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        // height: 100,
        margin: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        // color: Colors.orange,
        child: Column(
          children: [
            Expanded(
              child: Container(
                color: Colors.transparent,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(
                          left: DSCommonStyles.spacingSm,
                          top: DSCommonStyles.spacingSm,
                          right: DSCommonStyles.spacingSm,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: DSCommonStyles.spacingSm,
                          vertical: DSCommonStyles.spacingSm,
                        ),
                        decoration: BoxDecoration(
                          color: DSColors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Container(
                              // decoration: BoxDecoration(
                              //   border: Border(
                              //     bottom: BorderSide(
                              //       color: DSColors.borderColor,
                              //     ),
                              //   ),
                              // ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/card/tempCard/icon_manager-head.png",
                                          width: 20,
                                          height: 20,
                                        ),
                                        SizedBox(
                                          width: DSCommonStyles.spacingSm,
                                        ),
                                        const Text(
                                          "头像",
                                          style: TextStyle(),
                                        ),
                                        const Text(
                                          "*",
                                          style: TextStyle(
                                            color: Colors.red,
                                          ),
                                        ),
                                      ],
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
                                  DSTouchable(
                                    onPress: () async {
                                      showCupertinoModalPopup<dynamic>(
                                        context: context,
                                        builder: (context) {
                                          return CupertinoActionSheet(
                                            actions: <Widget>[
                                              CupertinoActionSheetAction(
                                                onPressed: () async {
                                                  Navigator.of(context).pop();
                                                  final List<AssetEntity>?
                                                      assets = await AssetPicker
                                                          .pickAssets(
                                                    context,
                                                    maxAssets: 1,
                                                  );
                                                  if (assets != null) {
                                                    _editController
                                                        .createOssStsUploadWithFile(
                                                            assets);
                                                  }
                                                },
                                                child: const Text('从相册选取'),
                                                // isDefaultAction: true,
                                              ),
                                              CupertinoActionSheetAction(
                                                onPressed: () async {
                                                  Navigator.of(context).pop();

                                                  final AssetEntity? entity =
                                                      await CameraPicker
                                                          .pickFromCamera(
                                                    context,
                                                  );
                                                  final List<AssetEntity>
                                                      listEntity = [];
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
                                            cancelButton:
                                                CupertinoActionSheetAction(
                                              onPressed: () {
                                                Navigator.of(context)
                                                    .pop('cancel');
                                              },
                                              child: const Text('取消'),
                                            ),
                                          );
                                        },
                                      );
                                    },
                                    child: Obx(
                                      () {
                                        return _editController
                                                .headImg.isNotEmpty
                                            ? DSImage.network(
                                                _editController.headImg,
                                                width: 36,
                                                height: 36,
                                                fit: BoxFit.fill,
                                              )
                                            : Container(
                                                width: 36,
                                                height: 36,
                                                decoration: BoxDecoration(
                                                  border: Border.all(
                                                    color: DSColors.borderColor,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                                child: Column(
                                                  children: [
                                                    Icon(
                                                      Icons.crop_original,
                                                      size: 20,
                                                      color: DSColors.color_9E,
                                                    ),
                                                    Text(
                                                      "图片",
                                                      style: TextStyle(
                                                        fontSize: 10,
                                                        color:
                                                            DSColors.color_9E,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            inputItemView(
                              img:
                                  "assets/images/card/tempCard/icon_manager-name.png",
                              hint: "姓名",
                              controller: _editController.personalInfo[0],
                            ),
                            inputItemView(
                              img: "assets/images/card/tempCard/dianhua.png",
                              hint: "电话",
                              keyboardType: TextInputType.phone,
                              inputFormatters: <TextInputFormatter>[
                                LengthLimitingTextInputFormatter(11),
                                FilteringTextInputFormatter
                                    .digitsOnly, // 限制输入为数字
                              ],
                              controller: _editController.personalInfo[1],
                            ),
                            inputItemView(
                              img:
                                  "assets/images/card/tempCard/icon_call_1.png",
                              hint: "微信",
                              isRequired: false,
                              inputFormatters: <TextInputFormatter>[
                                // LengthLimitingTextInputFormatter(18),
                                // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                                FilteringTextInputFormatter(
                                  RegExp("^[a-z0-9A-Z]+"),
                                  allow: true,
                                ), //只允许输入数字，字母
                              ],
                              controller: _editController.personalInfo[2],
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: EdgeInsets.only(
                          left: DSCommonStyles.spacingSm,
                          top: DSCommonStyles.spacingSm,
                          right: DSCommonStyles.spacingSm,
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: DSCommonStyles.spacingSm,
                          vertical: DSCommonStyles.spacingSm,
                        ),
                        decoration: BoxDecoration(
                          color: DSColors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            inputItemView(
                              img:
                                  "assets/images/card/tempCard/icon_company.png",
                              hint: "公司",
                              controller: _editController.companyInfo[0],
                            ),
                            inputItemView(
                              img:
                                  "assets/images/card/tempCard/icon_position_1.png",
                              hint: "职位",
                              controller: _editController.companyInfo[1],
                            ),
                            addCompanyAddr(),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            btnView(),
          ],
        ),
      ),
    );
  }
}
