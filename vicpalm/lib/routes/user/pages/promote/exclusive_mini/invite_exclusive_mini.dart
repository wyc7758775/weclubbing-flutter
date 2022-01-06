import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/regular.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/share_util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/share/controllers/share_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_settle_exclusive_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_common/w_btn_item_common.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_common/w_input_item_common.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2022/1/6 11:04
/// 说明: 邀请专属小程序
@GetXRouteGetPage(
  name: UserPageKeys.inviteExclusiveMiniPage,
)
class InviteExclusiveMiniPage extends StatefulWidget {
  ///邀请专属小程序
  const InviteExclusiveMiniPage({Key? key}) : super(key: key);

  @override
  _InviteExclusiveMiniPageState createState() =>
      _InviteExclusiveMiniPageState();
}

class _InviteExclusiveMiniPageState extends State<InviteExclusiveMiniPage> {
  /// 分享控制器
  final _shareController = Get.find<ShareController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// 基础信息
  final basisInfo = List.generate(6, (index) => TextEditingController());

  /// 分享参数
  final _shareCallback = ShareCallbackEntity().obs;

  /// 配置
  List<Map<String, Object>> itemList = [];

  /// 头像-临时上传列表
  final _headImgOssInfo = FileInfo(state: 0).obs;

  /// 获取头像-临时上传列表
  FileInfo get headImgOssInfo => _headImgOssInfo.value;

  /// 设置头像-临时上传列表
  set headImgOssInfo(FileInfo value) {
    _headImgOssInfo(value);
    _headImgOssInfo.refresh();
  }

  /// 头像
  final _headImg = "".obs;

  /// 获取头像
  String get headImg => _headImg.value;

  /// 设置头像
  set headImg(String value) {
    _headImg(value);
  }

  @override
  void initState() {
    super.initState();

    /// 邀请码
    if (_userController.userInfo.promoterCode != null) {
      basisInfo[5].text = _userController.userInfo.promoterCode!;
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
        "controller": basisInfo[0],
      },
      {
        "img": "assets/images/card/tempCard/icon_manager-head.png",
        "hint": "电话",
        "hintText": "客户的电话",
        "isRequired": false,
        "keyboardType": TextInputType.phone,
        "inputFormatters": <TextInputFormatter>[
          LengthLimitingTextInputFormatter(11),
          FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
        ],
        "controller": basisInfo[1],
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
        "controller": basisInfo[2],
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
        "controller": basisInfo[3],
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
        "controller": basisInfo[4],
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
        "controller": basisInfo[5],
      },
    ];
  }

  /// 处理头像右边文字显示问题
  String handleAvatarShow() {
    String text = "(可替换)";
    if (headImgOssInfo.state == 1) {
      text = "(上传进度: ${headImgOssInfo.progress!.toStringAsFixed(1)} %)";
    } else if (headImgOssInfo.state == 2) {
      text = "(上传失败)";
    } else {
      text = "(可替换)";
    }

    return text;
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
                      headImgOssInfo = path[0];
                      if (path[0].state == 0 && path[0].url != null) {
                        headImg = path[0].url!;
                      }
                    }
                  },
                );
              },
              child: Obx(
                () {
                  return headImg.isNotEmpty
                      ? DSImage.network(
                          headImg,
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
    // return otherItemView(
    //   hint: "头像",
    //   right: Row(
    //     children: [
    //       Padding(
    //         padding: const EdgeInsets.only(left: 10),
    //         child: Obx(() {
    //           return Text(
    //             handleAvatarShow(),
    //             style: const TextStyle(
    //               color: Colors.grey,
    //             ),
    //           );
    //         }),
    //       ),
    //       RepaintBoundary(
    //         child: DSTouchable(
    //           onPress: () async {
    //             AliyunController().pickerFile(
    //               context: context,
    //               max: 1,
    //               fileType: FileType.image,
    //               pickBack: (List<FileInfo> path) {
    //                 if (path.isNotEmpty) {
    //                    headImgOssInfo = path[0];
    //                   if (path[0].state == 0 && path[0].url != null) {
    //                      headImg = path[0].url!;
    //                   }
    //                 }
    //               },
    //             );
    //           },
    //           child: Obx(
    //             () {
    //               return  headImg.isNotEmpty
    //                   ? DSImage.network(
    //                        headImg,
    //                       width: 36,
    //                       height: 36,
    //                       fit: BoxFit.fill,
    //                     )
    //                   : Container(
    //                       width: 36,
    //                       height: 36,
    //                       decoration: BoxDecoration(
    //                         border: Border.all(
    //                           color: DSColors.borderColor,
    //                         ),
    //                         borderRadius: BorderRadius.circular(5),
    //                       ),
    //                       child: Icon(
    //                         Icons.crop_original,
    //                         size: 20,
    //                         color: DSColors.color_9E,
    //                       ),
    //                     );
    //             },
    //           ),
    //         ),
    //       ),
    //     ],
    //   ),
    // );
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
    // viewList.insert(
    //   itemList.length + 1,
    //   handleCategoryView(),
    // );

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
    if (headImgOssInfo.state == 1) {
      DSToast.show(text: "头像上传中,请稍后");
      return;
    }

    if (headImg.isEmpty) {
      DSToast.show(text: "请上传头像");
      return;
    }

    if (basisInfo[0].text.isEmpty) {
      DSToast.show(text: "请填写姓名");
      return;
    }

    if (basisInfo[1].text.isEmpty) {
      DSToast.show(text: "请填写电话");
      return;
    } else {
      if (!Regular.isChinaPhoneLegal(basisInfo[1].text)) {
        DSToast.show(text: "手机号码不合法");
        return;
      }
    }

    if (basisInfo[2].text.isEmpty) {
      DSToast.show(text: "请填写微信");
      return;
    }

    if (basisInfo[3].text.isEmpty) {
      DSToast.show(text: "请填写公司名称");
      return;
    }
    if (basisInfo[4].text.isEmpty) {
      DSToast.show(text: "请填写职位");
      return;
    }
    if (basisInfo[5].text.isEmpty) {
      DSToast.show(text: "请填写邀请码");
      return;
    }

    final title = "${_userController.userInfo.nickname}邀请开通个人专属小程序";

    const bg = IndustryConstant.link_personalInvite;

    _shareController.getShareParams(
      model: ShareSettleExclusiveEntity(
        userId: _userController.userId,
        promoterCode: basisInfo[5].text,
        merchantType: "pbc",
        company: basisInfo[3].text,
        userName: basisInfo[0].text,
        headimg: headImg,
        phone: basisInfo[1].text,
        wechatCode: basisInfo[2].text,
        position: basisInfo[4].text,
      ),
      path: SharePath.mini,
      type: ShareType.settleExclusive,
      callBack: (ShareCallbackEntity result) {
        _shareCallback(result);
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
      titleLabel: "邀请专属小程序",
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
                  titleLabel: "邀请专属小程序",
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
