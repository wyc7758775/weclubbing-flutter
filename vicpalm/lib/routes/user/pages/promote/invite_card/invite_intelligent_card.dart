import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart' as base;
import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/amap_pois_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/invite_intelligent_card_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/invite_intelligent_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/tag_tree_entity.dart';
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
  final _controller = Get.find<InviteIntelligentCardController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 经纬度
  final lat = 0.0.obs, lng = 0.0.obs;

  /// 边框
  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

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
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[0],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "微信",
        "hintText": "客户微信号",
        "isRequired": false,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[1],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "公司",
        "hintText": "客户的公司名称",
        "isRequired": true,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[2],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "职位",
        "hintText": "客户的职位",
        "isRequired": true,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[3],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "邀请码",
        "hintText": "您的邀请码",
        "isRequired": true,
        "keyboardType": TextInputType.number,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[4],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "姓名",
        "hintText": "客户姓名",
        "isRequired": true,
        "keyboardType": TextInputType.text,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[0],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "微信",
        "hintText": "客户微信号",
        "isRequired": false,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[1],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "公司",
        "hintText": "客户的公司名称",
        "isRequired": true,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[2],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "职位",
        "hintText": "客户的职位",
        "isRequired": true,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[3],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "邀请码",
        "hintText": "您的邀请码",
        "isRequired": true,
        "keyboardType": TextInputType.number,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[4],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "姓名",
        "hintText": "客户姓名",
        "isRequired": true,
        "keyboardType": TextInputType.text,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[0],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "微信",
        "hintText": "客户微信号",
        "isRequired": false,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[1],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "公司",
        "hintText": "客户的公司名称",
        "isRequired": true,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[2],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "职位",
        "hintText": "客户的职位",
        "isRequired": true,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[3],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "邀请码",
        "hintText": "您的邀请码",
        "isRequired": true,
        "keyboardType": TextInputType.number,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[4],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "姓名",
        "hintText": "客户姓名",
        "isRequired": true,
        "keyboardType": TextInputType.text,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[0],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "微信",
        "hintText": "客户微信号",
        "isRequired": false,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[1],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "公司",
        "hintText": "客户的公司名称",
        "isRequired": true,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[2],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "职位",
        "hintText": "客户的职位",
        "isRequired": true,
        "keyboardType": TextInputType.none,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[3],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "邀请码",
        "hintText": "您的邀请码",
        "isRequired": true,
        "keyboardType": TextInputType.number,
        "inputFormatters": TextInputType.none,
        "controller": _controller.basisInfo[4],
      },
    ];
  }

  /// 其他item
  Widget otherItemView({
    String img = "assets/images/card/tempCard/icon_manager-head.png",
    String hint = "标签",
    String hintText = "请输入",
    bool isRequired = true,
    bool isBorder = true,
    Widget? right,
    Function()? onTap,
  }) {
    return DSTouchable(
      onPress: onTap,
      child: Container(
        height: 48,
        padding: EdgeInsets.only(
          left: context.wbSize.s12,
          right: context.wbSize.s12,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: isBorder
                ? BorderSide(color: context.color_f1f2f5)
                : BorderSide.none,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Image.asset(
                    img,
                    width: 20,
                    height: 20,
                  ),
                  SizedBox(
                    width: context.wbSize.s12,
                  ),
                  Text(
                    hint,
                    style: context.t14,
                  ),
                  if (isRequired)
                    Text(
                      "*",
                      style: context.t14.color_red(context),
                    ),
                ],
              ),
            ),
            right ?? Container(),
          ],
        ),
      ),
    );
  }

  /// 输入框item
  Widget inputItemView({
    String img = "assets/images/card/tempCard/icon_manager-head.png",
    String hint = "标签",
    String hintText = "请输入",
    bool isRequired = true,
    bool isBorder = true,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    TextEditingController? controller,
  }) {
    return Container(
      height: 48,
      padding: EdgeInsets.only(
        left: context.wbSize.s12,
        right: context.wbSize.s12,
      ),
      decoration: BoxDecoration(
        border: Border(
          bottom: isBorder
              ? BorderSide(color: context.color_f1f2f5)
              : BorderSide.none,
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
            width: context.wbSize.s12,
          ),
          Text(
            hint,
            style: const TextStyle(),
          ),
          if (isRequired)
            Text(
              "*",
              style: context.t14.color_red(context),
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
                hintText: hintText,
                hintStyle: context.t14.color_858c96(context),
                fillColor: Colors.transparent, //背景颜色，必须结合filled: true,才有效
                filled: true, //重点，必须设置为true，fillColor才有效
                isCollapsed: true, //重点，相当于高度包裹的意思，必须设置为true，不然有默认奇妙的最小高度
                contentPadding: const EdgeInsets.symmetric(
                    // horizontal: 8,
                    // vertical: 10,
                    ), //内容内边距，影响高度
                border: _outlineInputBorder, //边框，一般下面的几个边框一起设置
                focusedBorder: _outlineInputBorder,
                enabledBorder: _outlineInputBorder,
                disabledBorder: _outlineInputBorder,
                focusedErrorBorder: _outlineInputBorder,
                errorBorder: _outlineInputBorder,
              ),
              onChanged: (value) {
                // _editController.addAddr = value;
              },
            ),
          ),
        ],
      ),
    );
  }

  /// 处理头像右边文字显示问题
  String handleAvatarShow() {
    String text = "(可替换)";
    if (_controller.headImgOssInfo.state == 1) {
      text =
          "(上传进度: ${_controller.headImgOssInfo.progress!.toStringAsFixed(1)} %)";
    } else if (_controller.headImgOssInfo.state == 2) {
      text = "(上传失败, 将使用原旧头像)";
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
                      width: context.wbSize.s12,
                    ),
                    const Text(
                      "地址定位",
                      style: TextStyle(),
                    ),
                    Text(
                      "*",
                      style: context.t14.color_red(context),
                    ),
                  ],
                ),
              ),
            ],
          ),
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
                    // lat(double.parse(locations[0]));
                    // lng(double.parse(locations[1]));
                  }
                }

                // _editController.pname(value.pname);
                // _editController.cityname(value.cityname);
                // _editController.adname(value.adname);
                // _editController.addAddr = value.address ?? "";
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
                    _controller.addAddr.isNotEmpty
                        ? _controller.addAddr
                        : "请填写详细地址",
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
            top: context.wbSize.s12,
          ),
          child: getMap(context),
        ),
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
    return otherItemView(
      hint: "头像",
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
          DSTouchable(
            onPress: () async {
              AliyunController().pickerFile(
                context: context,
                fileType: FileType.image,
                listener: AliyunListener(
                  onCreate: (String uploadId) {
                    print('print 14:37: 创建了: ${uploadId}');
                  },
                  onProgress: (String uploadId, int done, int total) {
                    print(
                        'print 14:37: 开始了: ${uploadId}, done: ${done}, total: ${total}');
                  },
                  onError: (String uploadId, String error) {
                    print('print 14:37: 报错了: ${uploadId}, error: ${error}');
                  },
                  onSuccess: (String uploadId, String url, String objectKey) {
                    print(
                        'print 14:37: 成功了: ${uploadId}, url: ${url}, objectKey: ${objectKey}');
                  },
                ),
                pickBack: (List<FileInfo> path) {
                  print('print 16:16: ${path}');
                },
              );
              // Get.bottomSheet<Widget>(
              //   BottomShellView(
              //     items: [
              //       BottomShellItem(
              //         title: "从相册选取",
              //         tap: () async {
              //           Navigator.of(context).pop();
              //           final List<AssetEntity>? assets =
              //               await AssetPicker.pickAssets(
              //             context,
              //             maxAssets: 1,
              //           );
              //           if (assets != null) {
              //             // _editController
              //             //     .createOssStsUploadWithFile(assets);
              //           }
              //         },
              //       ),
              //       BottomShellItem(
              //         title: "拍照",
              //         tap: () async {
              //           Navigator.of(context).pop();
              //
              //           final AssetEntity? entity =
              //               await CameraPicker.pickFromCamera(
              //             context,
              //           );
              //           final List<AssetEntity> listEntity = [];
              //           if (entity != null) {
              //             listEntity.add(entity);
              //
              //             if (listEntity.isNotEmpty) {
              //               // _liveRoomSettingsController
              //               //     .createOssStsUploadWithFile(listEntity);
              //             }
              //           }
              //         },
              //       ),
              //       BottomShellItem(
              //         title: "取消",
              //         tap: () {
              //           Get.back<dynamic>();
              //         },
              //       ),
              //     ],
              //   ),
              // );
              // showCupertinoModalPopup<dynamic>(
              //   context: context,
              //   builder: (context) {
              //     return CupertinoActionSheet(
              //       actions: <Widget>[
              //         CupertinoActionSheetAction(
              //           onPressed: () async {
              //             Navigator.of(context).pop();
              //             final List<AssetEntity>? assets =
              //                 await AssetPicker.pickAssets(
              //               context,
              //               maxAssets: 1,
              //             );
              //             if (assets != null) {
              //               // _editController
              //               //     .createOssStsUploadWithFile(assets);
              //             }
              //           },
              //           child: const Text('从相册选取'),
              //           // isDefaultAction: true,
              //         ),
              //         CupertinoActionSheetAction(
              //           onPressed: () async {
              //             Navigator.of(context).pop();
              //
              //             final AssetEntity? entity =
              //                 await CameraPicker.pickFromCamera(
              //               context,
              //             );
              //             final List<AssetEntity> listEntity = [];
              //             if (entity != null) {
              //               listEntity.add(entity);
              //
              //               if (listEntity.isNotEmpty) {
              //                 // _liveRoomSettingsController
              //                 //     .createOssStsUploadWithFile(listEntity);
              //               }
              //             }
              //           },
              //           child: const Text('拍照'),
              //           // isDestructiveAction: true,
              //         ),
              //       ],
              //       cancelButton: CupertinoActionSheetAction(
              //         onPressed: () {
              //           Navigator.of(context).pop('cancel');
              //         },
              //         child: const Text('取消'),
              //       ),
              //     );
              //   },
              // );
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
        ],
      ),
    );
  }

  /// 处理行业分类
  Widget handleCategoryView() {
    return otherItemView(
      hint: "行业分类",
      isBorder: false,
      onTap: () {
        Get.toNamed<dynamic>(GoodsManagePageKeys.businessIndustry)!
            .then((dynamic value) {
          if (value != null) {
            _controller.category = value as TagTreeSubsSubs;
          }
        });
      },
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
    );
  }

  /// 处理基础item
  Widget handleBaseItemView() {
    final viewList = List.generate(
      itemList.length,
      (index) {
        return inputItemView(
          hint: itemList[index]["hint"] as String,
          hintText: itemList[index]["hintText"] as String,
          isRequired: itemList[index]["isRequired"] as bool,
          controller: itemList[index]["controller"] as TextEditingController,
          keyboardType: itemList[index]["keyboardType"] as TextInputType,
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
  }

  /// 按钮
  Widget btnView() {
    return DSTouchable(
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: context.color_primary,
          borderRadius: BorderRadius.circular(100),
        ),
        alignment: Alignment.center,
        child: Text(
          "邀请智能名片",
          style: context.t14.color_ffffff(context),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "邀请智能名片",
      backgroundColor: Colors.deepOrange,
      body: Container(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).padding.bottom,
        ),
        child: SingleChildScrollView(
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
                // Container(
                //   padding: EdgeInsets.symmetric(
                //     horizontal: context.wbSize.s12,
                //     vertical: context.wbSize.s12,
                //   ),
                //   decoration: BoxDecoration(
                //     color: DSColors.white,
                //     borderRadius: BorderRadius.circular(8),
                //   ),
                //   child: Column(
                //     children: [
                //       addCompanyAddr(),
                //     ],
                //   ),
                // ),
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: context.wbSize.s12,
                  ),
                  child: Text(
                    "注: 带 * 号表示必填项",
                    style: context.t14.color_red(context),
                  ),
                ),
                btnView(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
