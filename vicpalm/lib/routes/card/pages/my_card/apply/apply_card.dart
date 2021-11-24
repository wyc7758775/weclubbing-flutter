import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/apply_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/apply/apply_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/apply/apply_request.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/apply_card_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/11/19 15:13
/// 说明: 申请名片
@GetXRouteGetPage(
  name: CardPageKeys.applyCard,
  binding: ApplyCardBinding,
)
class ApplyCard extends StatefulWidget {
  /// 申请名片
  const ApplyCard({Key? key}) : super(key: key);

  @override
  _ApplyCardState createState() => _ApplyCardState();
}

class _ApplyCardState extends State<ApplyCard> {
  /// 控制器
  final _applyCardController = Get.find<ApplyCardController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  @override
  void initState() {
    super.initState();
  }

  /// 边框
  final _outlineInputBorder = const OutlineInputBorder(
    gapPadding: 0,
    // borderSide: BorderSide(
    //   color: Colors.grey,
    // ),
    borderSide: BorderSide.none,
  );

  /// 输入框item
  Widget inputItemView({
    String hint = "标签",
    String hintText = "请输入",
    bool isRequired = true,
    bool enabled = true,
    TextInputType? keyboardType,
    List<TextInputFormatter>? inputFormatters,
    int maxLines = 1,
    TextEditingController? controller,
    bool isBorder = true,
    Function(String)? onChanged,
  }) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: isBorder
              ? BorderSide(
                  color: DSColors.borderColor,
                )
              : BorderSide.none,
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
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }

  /// 处理头像右边文字显示问题
  String handleAvatarShow() {
    String text = "(可替换)";
    if (_applyCardController.headImgOssInfo.state == 1) {
      text =
          "(上传进度: ${_applyCardController.headImgOssInfo.progress!.toStringAsFixed(1)} %)";
    } else if (_applyCardController.headImgOssInfo.state == 2) {
      text = "(上传失败, 将使用原旧头像)";
    } else {
      text = "(可替换)";
    }

    return text;
  }

  @override
  Widget build(BuildContext context) {
    /// 头部
    Widget headItemView() {
      return Obx(() {
        return Container(
          padding: EdgeInsets.only(
            left: context.wbSize.s12,
            top: context.wbSize.s12,
            right: context.wbSize.s12,
            bottom: context.wbSize.s16,
          ),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: NetworkImage(
                _applyCardController.bgList.isNotEmpty
                    ? _applyCardController.bgList[0]
                    : "assets/images/card/card_01.png",
              ),
              fit: BoxFit.cover,
            ),
            // border: Border.all(
            //   color: DSColors.white,
            //   width: 1,
            // ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 60,
                color: Colors.transparent,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Obx(() {
                        return DSImage.network(
                          _applyCardController.headImg,
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        );
                      }),
                    ),
                    SizedBox(
                      width: context.wbSize.s12,
                    ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() {
                            return Text(
                              _applyCardController.name,
                              overflow: TextOverflow.ellipsis,
                              style: context.t16.color_ffffff(context),
                            );
                          }),
                          Obx(() {
                            return Text(
                              _applyCardController.position,
                              overflow: TextOverflow.ellipsis,
                              style: context.t12.color_ffffff(context),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: context.wbSize.s15,
              ),
              Text(
                "公司: ${_applyCardController.company}",
                overflow: TextOverflow.ellipsis,
                style: context.t12.color_ffffff(context),
              ),
              SizedBox(
                height: context.wbSize.s12,
              ),
              Text(
                "电话: ${_applyCardController.phone}",
                overflow: TextOverflow.ellipsis,
                style: context.t12.color_ffffff(context),
              ),
              SizedBox(
                height: context.wbSize.s12,
              ),
              Text(
                "地址: ${_applyCardController.addr}",
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: context.t12.color_ffffff(context),
              ),
            ],
          ),
        );
      });
    }

    /// 底部btn
    Widget btnView() {
      return DSTouchable(
        onPress: _applyCardController.handleApplyMerchantClerk,
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: context.color_primary,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            "提交审核",
            style: context.t14.color_ffffff(
              context,
            ),
          ),
        ),
      );
    }

    return PageWidget(
      titleLabel: "申请名片",
      body: DSLoader(
        request: () async {
          if (_applyCardController.info['item'] != null) {
            final applyRequest =
                _applyCardController.info['item'] as ApplyRequest;

            _applyCardController.applyRequest = applyRequest;

            if (applyRequest.isManage != null) {
              _applyCardController.position =
                  applyRequest.isManage! ? '企业管理' : '事业合伙人';
            }

            _applyCardController.name = applyRequest.nickname ??
                (_userController.userInfo.nickname ?? "");
            _applyCardController.headImg = applyRequest.headimg ??
                (_userController.userInfo.headimg ?? "");
            _applyCardController.company = applyRequest.company;
            _applyCardController.phone =
                applyRequest.phone ?? (_userController.userInfo.phone ?? "");

            _applyCardController.basisInfo[0].text = _applyCardController.name;
            _applyCardController.basisInfo[1].text =
                _applyCardController.position;

            if (applyRequest.merchantCode.isNotEmpty) {
              _applyCardController
                  .getClerkApplyState(merchantCode: applyRequest.merchantCode)
                  .then((value) {
                if (value != null) {
                  if (value == 1) {
                    DSDialog.show(
                      titleText: '提示',
                      messageText: '您已经是该企业合伙人，请勿重复申请！',
                      onConfirm: () {
                        Get.back<dynamic>();
                      },
                    );
                  } else if (value == 2) {
                    DSDialog.show(
                      titleText: '提示',
                      messageText: '您的名片正在申请中，请勿重复申请!',
                      onConfirm: () {
                        Get.back<dynamic>();
                      },
                    );
                  }
                }
              });

              _applyCardController
                  .getMerchantInfo(merchantCode: applyRequest.merchantCode)
                  .then((value) {
                if (value != null) {
                  _applyCardController.addr = value.addr ?? "";
                }
              });

              final result = await _applyCardController.getStyleAll(
                loading: false,
              );

              if (result != null) {
                for (int i = 0; i < result.length; i++) {
                  if (result[i].styleValue == "business") {
                    dynamic item = json.decode(result[i].jsonUrl.toString());

                    if (item != null &&
                        item[0] != null &&
                        item[0]["clerkskin"] != null) {
                      final clerkskin = item[0]["clerkskin"] as List<dynamic>;

                      final bgListItem = <String>[];

                      for (int j = 0; j < clerkskin.length; j++) {
                        bgListItem.add(clerkskin[j].toString());
                      }

                      _applyCardController.bgList = bgListItem;
                    }
                  }
                }
              }
            }
          }

          return const DSLoaderEvent.done();
        },
        builder: (BuildContext context) {
          return Container(
            width: MediaQuery.of(context).size.width,
            height: MediaQuery.of(context).size.height,
            padding: EdgeInsets.only(
              left: context.wbSize.s12,
              top: context.wbSize.s12,
              right: context.wbSize.s12,
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).padding.bottom,
            ),
            // color: Colors.orange,
            child: SingleChildScrollView(
              child: Column(
                children: [
                  headItemView(),
                  SizedBox(
                    height: context.wbSize.s15,
                  ),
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
                          width: 80,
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
                              context: context,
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
                                          _applyCardController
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
                                            await CameraPicker.pickFromCamera(
                                          context,
                                        );
                                        final List<AssetEntity> listEntity = [];
                                        if (entity != null) {
                                          listEntity.add(entity);

                                          if (listEntity.isNotEmpty) {
                                            _applyCardController
                                                .createOssStsUploadWithFile(
                                                    listEntity);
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
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5),
                            child: Obx(() {
                              return DSImage.network(
                                _applyCardController.headImg,
                                width: 36,
                                height: 36,
                                fit: BoxFit.cover,
                              );
                            }),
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
                    hintText: "请输入您的姓名",
                    controller: _applyCardController.basisInfo[0],
                    inputFormatters: <TextInputFormatter>[
                      LengthLimitingTextInputFormatter(30),
                      // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                      // FilteringTextInputFormatter(
                      //   RegExp("^[a-z0-9A-Z]+"),
                      //   allow: true,
                      // ), //只允许输入数字，字母
                    ],
                    onChanged: (value) {
                      _applyCardController.name = value;
                    },
                  ),
                  inputItemView(
                    hint: "职位",
                    hintText: "请输入您的职位",
                    controller: _applyCardController.basisInfo[1],
                    inputFormatters: <TextInputFormatter>[
                      LengthLimitingTextInputFormatter(30),
                      // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                      // FilteringTextInputFormatter(
                      //   RegExp("^[a-z0-9A-Z]+"),
                      //   allow: true,
                      // ), //只允许输入数字，字母
                    ],
                    onChanged: (value) {
                      _applyCardController.position = value;
                    },
                  ),
                  inputItemView(
                    hint: "微信",
                    hintText: "选填 请输入微信号",
                    controller: _applyCardController.basisInfo[2],
                    inputFormatters: <TextInputFormatter>[
                      LengthLimitingTextInputFormatter(60),
                      // FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
                      FilteringTextInputFormatter(
                        RegExp("^[a-z0-9A-Z]+"),
                        allow: true,
                      ), //只允许输入数字，字母
                    ],
                    onChanged: (value) {
                      _applyCardController.wx = value;
                    },
                  ),
                  SizedBox(
                    height: context.wbSize.s24 * 2,
                  ),
                  btnView(),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
