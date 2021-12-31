import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/w_common/w_input_item_common.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// create by 韦斌 on 2021/12/27 19:46
/// 说明: 基础信息
class BasicInfoPartPage extends StatefulWidget {
  /// 基础信息
  const BasicInfoPartPage({Key? key}) : super(key: key);

  @override
  _BasicInfoPartPageState createState() => _BasicInfoPartPageState();
}

class _BasicInfoPartPageState extends State<BasicInfoPartPage> {
  /// 设置控制器
  final _editCardController = Get.find<EditCardController>();

  /// 行宽
  final double rowWidth = 60;

  /// 行高
  final double rowHeight = 48;

  /// 配置项
  List<Map<String, Object>> itemList = [];

  @override
  void initState() {
    super.initState();
    itemList = [
      {
        "hint": "姓名",
        "hintText": "请输入姓名",
        "keyboardType": TextInputType.text,
        "inputFormatters": <TextInputFormatter>[
          LengthLimitingTextInputFormatter(20),
        ],
        "controller": _editCardController.basisInfo[0],
      },
      {
        "hint": "职位",
        "enabled": false,
        "hintText": "请输入您的职位",
        "keyboardType": TextInputType.text,
        "inputFormatters": <TextInputFormatter>[],
        "controller": _editCardController.basisInfo[1],
      },
      {
        "hint": "手机号码",
        "hintText": "请输入手机号",
        "keyboardType": TextInputType.number,
        "inputFormatters": <TextInputFormatter>[
          LengthLimitingTextInputFormatter(11),
          FilteringTextInputFormatter.digitsOnly, // 限制输入为数字
        ],
        "controller": _editCardController.basisInfo[2],
      },
      {
        "hint": "微信",
        "hintText": "选填 请输入微信号",
        "keyboardType": TextInputType.text,
        "inputFormatters": <TextInputFormatter>[
          FilteringTextInputFormatter(
            RegExp("^[a-z0-9A-Z]+"),
            allow: true,
          ), // 只允许输入数字，字母
        ],
        "controller": _editCardController.basisInfo[3],
      },
    ];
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

  /// 处理头像
  Widget handleHeadImgView() {
    return InputItemSecond(
      width: rowWidth,
      height: rowHeight,
      padding: EdgeInsets.zero,
      hint: "头像",
      right: Row(
        children: [
          RepaintBoundary(
            child: DSTouchable(
              onPress: () async {
                AliyunController().pickerFile(
                  context: context,
                  max: 1,
                  fileType: FileType.image,
                  pickBack: (List<FileInfo> path) {
                    if (path.isNotEmpty) {
                      _editCardController.avatarUploadInfo = path[0];
                      if (path[0].state == 0 && path[0].url != null) {
                        _editCardController.avatar = path[0].url!;
                      }
                    }
                  },
                );
              },
              child: Obx(
                () {
                  return _editCardController.avatar.isNotEmpty
                      ? Container(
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
                      : Container(
                          width: 30,
                          height: 30,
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
    );
  }

  /// 处理基础item
  Widget handleBaseItemView() {
    List<Widget> viewList = List.generate(
      itemList.length,
      (index) {
        return InputItemSecond.input(
          width: rowWidth,
          height: rowHeight,
          padding: EdgeInsets.zero,
          enabled: itemList[index]["enabled"] != null
              ? itemList[index]["enabled"] as bool
              : null,
          inputFormatters:
              itemList[index]["inputFormatters"] as List<TextInputFormatter>,
          hint: itemList[index]["hint"] as String,
          hintText: itemList[index]["hintText"] as String,
          controller: itemList[index]["controller"] as TextEditingController,
          keyboardType: itemList[index]["keyboardType"] as TextInputType,
          style: context.t15.color_27292b(context),
        );
      },
    );

    viewList.insert(
      0,
      handleHeadImgView(),
    );

    return Column(
      children: viewList,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(text: "基础信息"),
          handleBaseItemView(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
