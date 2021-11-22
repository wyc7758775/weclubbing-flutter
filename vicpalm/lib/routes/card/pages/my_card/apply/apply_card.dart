import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/apply_card_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/apply/apply_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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
  /// 直播设置控制器
  // final _editCardController = Get.put(EditCardController());

  /// 控制器
  final _applyCardController = Get.find<ApplyCardController>();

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

  // /// 处理头像右边文字显示问题
  // String handleAvatarShow() {
  //   String text = "(可替换)";
  //   if (_editCardController.avatarUploadInfo.state == 1) {
  //     text =
  //         "(上传进度: ${_editCardController.avatarUploadInfo.progress!.toStringAsFixed(1)} %)";
  //   } else if (_editCardController.avatarUploadInfo.state == 2) {
  //     text = "(上传失败, 将使用原旧头像)";
  //   } else {
  //     text = "(可替换)";
  //   }
  //
  //   return text;
  // }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "申请名片",
      body: Container(
        // width: 100,
        // height: 100,
        color: Colors.orange,
        child: Column(
          children: [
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
                                    // _editCardController
                                    //     .createOssStsUploadWithFile(assets);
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
                    child: Text("12"),
                    // child: Obx(
                    //   () {
                    //     return _editCardController.avatar.isNotEmpty
                    //         ? Container(
                    //             margin: const EdgeInsets.only(
                    //               left: 20,
                    //             ),
                    //             decoration: BoxDecoration(
                    //               border: Border.all(
                    //                 color: DSColors.borderColor,
                    //               ),
                    //               borderRadius: BorderRadius.circular(5),
                    //             ),
                    //             child: ClipRRect(
                    //               borderRadius: BorderRadius.circular(5),
                    //               child: DSImage.network(
                    //                 _editCardController.avatar,
                    //                 width: 30,
                    //                 height: 30,
                    //                 fit: BoxFit.fill,
                    //               ),
                    //             ),
                    //           )
                    //         : Container();
                    //   },
                    // ),
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 10),
                  //   child: Obx(() {
                  //     return Text(
                  //       "",
                  //       // handleAvatarShow(),
                  //       style: const TextStyle(
                  //         color: Colors.grey,
                  //       ),
                  //     );
                  //   }),
                  // ),
                ],
              ),
            ),
            inputItemView(
              hint: "姓名",
              hintText: "请输入您的姓名",
            ),
            inputItemView(
              hint: "职位",
              hintText: "请输入您的职位",
            ),
            inputItemView(
              hint: "微信",
              hintText: "选填 请输入微信号",
            ),
          ],
        ),
      ),
    );
  }
}
