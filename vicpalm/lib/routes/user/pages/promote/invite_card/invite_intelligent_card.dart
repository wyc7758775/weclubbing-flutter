import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart' as base;
import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/addr_popup_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_settle_365_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/invite_intelligent_card_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/invite_intelligent_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/invite_card/invite_intelligent_card_map.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_common/w_btn_item_common.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_common/w_input_item_common.dart';
import 'package:com_weclubbing_vicpalm/widgets/bottom_shell/bottom_shell.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/invite_intelligent_card_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/12/14 10:44
/// 说明: 邀请智能名片
@GetXRouteGetPage(
  name: UserPageKeys.inviteIntelligentCard,
  binding: InviteIntelligentCardBinding,
)
class InviteIntelligentCard extends StatefulWidget {
  /// 邀请智能名片
  const InviteIntelligentCard({Key? key}) : super(key: key);

  @override
  _InviteIntelligentCardState createState() => _InviteIntelligentCardState();
}

class _InviteIntelligentCardState extends State<InviteIntelligentCard> {
  /// 分享控制器
  final _shareController = Get.find<ShareController>();

  /// 控制器
  final _controller = Get.find<InviteIntelligentCardController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 经纬度
  final lat = 0.0.obs, lng = 0.0.obs;

  /// 配置的分享视图
  List<Map<String, Object>> itemList = [];

  @override
  void initState() {
    super.initState();

    /// 邀请码
    if (_userController.userInfo.promoterCode != null) {
      _controller.basisInfo[4].text = _userController.userInfo.promoterCode!;
    }

    itemList = [
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "姓名",
        "hintText": "客户姓名",
        "isRequired": true,
        "keyboardType": TextInputType.text,
        "inputFormatters": <TextInputFormatter>[
          LengthLimitingTextInputFormatter(20),
        ],
        "controller": _controller.basisInfo[0],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "微信",
        "hintText": "客户微信号",
        "isRequired": false,
        "keyboardType": TextInputType.text,
        "inputFormatters": <TextInputFormatter>[
          LengthLimitingTextInputFormatter(20),
          // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
          FilteringTextInputFormatter(
            RegExp("^[a-z0-9A-Z]+"),
            allow: true,
          ), //只允许输入数字，字母
        ],
        "controller": _controller.basisInfo[1],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "公司",
        "hintText": "客户的公司名称",
        "isRequired": true,
        "keyboardType": TextInputType.text,
        "inputFormatters": <TextInputFormatter>[
          LengthLimitingTextInputFormatter(20),
        ],
        "controller": _controller.basisInfo[2],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "职位",
        "hintText": "客户的职位",
        "isRequired": true,
        "keyboardType": TextInputType.text,
        "inputFormatters": <TextInputFormatter>[
          LengthLimitingTextInputFormatter(20),
        ],
        "controller": _controller.basisInfo[3],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "邀请码",
        "hintText": "您的邀请码",
        "isRequired": true,
        "keyboardType": TextInputType.number,
        "inputFormatters": <TextInputFormatter>[
          FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
          LengthLimitingTextInputFormatter(20),
        ],
        "controller": _controller.basisInfo[4],
      },
    ];
  }

  /// 处理头像右边文字显示问题
  String handleAvatarShow() {
    String text = "(可替换)";
    if (_controller.headImgOssInfo.state == 1) {
      text =
          "(上传进度: ${_controller.headImgOssInfo.progress!.toStringAsFixed(1)} %)";
    } else if (_controller.headImgOssInfo.state == 2) {
      text = "(上传失败)";
    } else {
      text = "(可替换)";
    }

    return text;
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

  /// 添加地址
  Widget addAddr() {
    return Column(
      children: [
        InputItemFirst(
          padding: EdgeInsets.zero,
          isRequired: true,
          left: Padding(
            padding: EdgeInsets.only(right: context.wbSize.s12),
            child: Image.asset(
              "assets/images/card/tempCard/icon_manager-head.png",
              width: 20,
              height: 20,
            ),
          ),
          hint: "地址定位",
        ),

        SizedBox(
          height: context.wbSize.s12,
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

                _controller.pname(value.pname);
                _controller.cityname(value.cityname);
                _controller.adname(value.adname);
                _controller.addAddr = value.address ?? "";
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
                    _controller.pname.isNotEmpty &&
                            _controller.cityname.isNotEmpty &&
                            _controller.adname.isNotEmpty
                        ? "${_controller.pname.value}${_controller.cityname.value}${_controller.adname.value}"
                        : "请定位您的地址",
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
          height: context.wbSize.s12,
        ),
        DSTouchable(
          onPress: () {
            AddrPopup.show(
              data: _controller.addAddr,
              callBack: (value) {
                _controller.addAddr = value;
              },
            );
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
                    _controller.addAddr.isNotEmpty
                        ? _controller.addAddr
                        : "请填写详细地址",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 3,
                    style: context.t14.color_858c96(context),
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
            top: context.wbSize.s12,
          ),
          // child: getMap(context),
        ),
        // Padding(
        //   padding: EdgeInsets.only(
        //     left: 34,
        //     top: context.wbSize.s12,
        //   ),
        //   child: const InviteIntelligentCardMap(),
        // ),
      ],
    );
  }

  /// 添加地址
  Widget addCompanyAddr() {
    // if (type.value == "edit") {
    // return inputItemView(
    //   img: "assets/images/card/tempCard/icon_position_1.png",
    //   hint: "公司地址",
    //   maxLines: 2,
    //   // controller: _editController.companyInfo[2],
    // );
    // }

    // if (type.value == "add") {
    return addAddr();
    // }

    return Container();
  }

  /// 处理头像
  Widget handleHeadImgView() {
    return InputItemFirst(
      left: Padding(
        padding: EdgeInsets.only(right: context.wbSize.s12),
        child: Image.asset(
          "assets/images/card/tempCard/icon_manager-head.png",
          width: 20,
          height: 20,
        ),
      ),
      hint: "头像",
      isRequired: true,
      right: Row(
        children: [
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
          RepaintBoundary(
            child: DSTouchable(
              onPress: () async {
                AliyunController().pickerFile(
                  context: context,
                  max: 1,
                  fileType: FileType.image,
                  pickBack: (List<FileInfo> path) {
                    if (path.isNotEmpty) {
                      _controller.headImgOssInfo = path[0];
                      if (path[0].state == 0 && path[0].url != null) {
                        _controller.headImg = path[0].url!;
                      }
                    }
                  },
                );
              },
              child: Obx(
                () {
                  return _controller.headImg.isNotEmpty
                      ? DSImage.network(
                          _controller.headImg,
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
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Icon(
                            Icons.crop_original,
                            size: 20,
                            color: DSColors.color_9E,
                          ),
                        );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 处理行业分类
  Widget handleCategoryView() {
    return DSTouchable(
      onPress: () {
        Get.toNamed<dynamic>(GoodsManagePageKeys.businessIndustry)!
            .then((dynamic value) {
          if (value != null) {
            _controller.category = value as TagTreeSubsSubs;
          }
        });
      },
      child: InputItemFirst(
        left: Padding(
          padding: EdgeInsets.only(right: context.wbSize.s12),
          child: Image.asset(
            "assets/images/card/tempCard/icon_manager-head.png",
            width: 20,
            height: 20,
          ),
        ),
        hint: "行业分类",
        isRequired: true,
        right: Row(
          children: [
            Obx(() {
              return Text(
                _controller.category.name ?? "",
                style: context.t14,
              );
            }),
            Icon(
              Icons.arrow_forward_ios,
              size: 15,
              color: context.color_858c96,
            ),
          ],
        ),
      ),
    );
  }

  /// 处理基础item
  Widget handleBaseItemView() {
    TextStyle style = context.t15.color_27292b(context);
    TextStyle hintStyle = context.t15.color_dadee2(context);

    List<Widget> viewList = List.generate(
      itemList.length,
      (index) {
        return InputItemFirst.input(
          left: Padding(
            padding: EdgeInsets.only(right: context.wbSize.s12),
            child: Image.asset(
              "assets/images/card/tempCard/icon_manager-head.png",
              width: 20,
              height: 20,
            ),
          ),
          hint: itemList[index]["hint"] as String,
          hintText: itemList[index]["hintText"] as String,
          isRequired: itemList[index]["isRequired"] as bool,
          controller: itemList[index]["controller"] as TextEditingController,
          keyboardType: itemList[index]["keyboardType"] as TextInputType,
          inputFormatters:
              itemList[index]["inputFormatters"] as List<TextInputFormatter>,
          style: style,
          hintStyle: hintStyle,
        );
      },
    );

    viewList.insert(
      0,
      handleHeadImgView(),
    );
    viewList.insert(
      itemList.length + 1,
      handleCategoryView(),
    );

    return Column(
      children: viewList,
    );
    // final length = itemList.length + 1;
    //
    // return ListView.builder(
    //   itemCount: length,
    //   itemBuilder: (BuildContext context, int index) {
    //     if (index == 0) {
    //       return handleHeadImgView();
    //     } else {
    //       index = index - 1;
    //       return inputItemView(
    //         hint: itemList[index]["hint"] as String,
    //         hintText: itemList[index]["hintText"] as String,
    //         isRequired: itemList[index]["isRequired"] as bool,
    //         controller: itemList[index]["controller"] as TextEditingController,
    //         keyboardType: itemList[index]["keyboardType"] as TextInputType,
    //       );
    //     }
    //   },
    // );
  }

  /// 处理点击事件
  void handleSubmit() {
    if (_controller.headImgOssInfo.state == 1) {
      DSToast.show(text: "头像上传中,请稍后");
      return;
    }

    if (_controller.headImg.isEmpty) {
      DSToast.show(text: "请上传头像");
      return;
    }

    if (_controller.basisInfo[0].text.isEmpty) {
      DSToast.show(text: "请填写姓名");
      return;
    }

    if (_controller.basisInfo[1].text.isEmpty) {
      DSToast.show(text: "请填写微信");
      return;
    }

    if (_controller.basisInfo[2].text.isEmpty) {
      DSToast.show(text: "请填写公司名称");
      return;
    }
    if (_controller.basisInfo[3].text.isEmpty) {
      DSToast.show(text: "请填写职位");
      return;
    }
    if (_controller.basisInfo[4].text.isEmpty) {
      DSToast.show(text: "请填写邀请码");
      return;
    }

    if ((_controller.category.name ?? "").isEmpty) {
      DSToast.show(text: "请选择行业分类");
      return;
    }

    if (_controller.pname.isEmpty &&
        _controller.cityname.isEmpty &&
        _controller.adname.isEmpty) {
      DSToast.show(text: "请定位您的地址");
      return;
    }

    if (_controller.addAddr.isEmpty) {
      DSToast.show(text: "请填写详细地址");
      return;
    }

    final title = "${_userController.userInfo.nickname}邀请您开通智能名片";
    const bg = IndustryConstant.link_365Invite;

    _shareController.getShareParams(
      model: ShareSettle365Entity(
        userId: _userController.userId,
        promoterCode: _controller.basisInfo[4].text,
        name: _controller.basisInfo[2].text,
        lat: lat.value.toString(),
        lng: lng.value.toString(),
        clerkName: _controller.basisInfo[0].text,
        clerkHeadimg: _controller.headImg,
        clerkWx: _controller.basisInfo[1].text,
        clerkPosition: _controller.basisInfo[3].text,
        tagCode: _controller.category.code,
        tagName: _controller.category.name,
      ),
      path: SharePath.mini,
      type: ShareType.settle365,
      callBack: (ShareCallbackEntity result) {
        if ((result.webPageUrl ?? "").isNotEmpty &&
            (result.userName ?? "").isNotEmpty) {
          /// 会话
          ShareUtil().shareMiniProgram(
            userName: result.userName!,
            webPageUrl: result.webPageUrl!,
            title: title,
            image: bg,
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "邀请智能名片",
      // backgroundColor: Colors.deepOrange,
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).padding.bottom,
          ),
          child: Container(
            margin: EdgeInsets.only(
              left: context.wbSize.s12,
              top: context.wbSize.s12,
              right: context.wbSize.s12,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: context.color_ffffff,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: handleBaseItemView(),
                ),
                SizedBox(
                  height: context.wbSize.s12,
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: context.wbSize.s12,
                    vertical: context.wbSize.s12,
                  ),
                  decoration: BoxDecoration(
                    color: DSColors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      addCompanyAddr(),
                    ],
                  ),
                ),
                SizedBox(
                  height: context.wbSize.s12,
                ),
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: context.wbSize.s12,
                  ),
                  child: Text(
                    "注: 带 * 号表示必填项",
                    style: context.t14.color_red(context),
                  ),
                ),
                BtnItemFirst(
                  onTap: handleSubmit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
