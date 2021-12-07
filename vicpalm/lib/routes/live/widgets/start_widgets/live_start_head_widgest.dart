import 'dart:ui';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

///
class LiveStartHeadWidgets extends StatefulWidget {
  ///
  const LiveStartHeadWidgets({
    Key? key,
  }) : super(key: key);

  @override
  State<LiveStartHeadWidgets> createState() => _LiveStartHeadWidgetsState();
}

class _LiveStartHeadWidgetsState extends State<LiveStartHeadWidgets> {
  /// 开始控制器
  final _startController = Get.find<LiveStartPushController>();

  /// 推流控制器
  // final _pushController = Get.find<LivePushController>();

  /// 直播间标题控制器
  final _liveTextCtrl = TextEditingController();

  ///
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return _pictureAlbumView();
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _liveTextCtrl.text = _startController.liveText;
  }

  /// 图片相册
  Widget _pictureAlbumView() {
    final TextEditingController nameController = TextEditingController();
    final liveImage = _startController.liveImage;
    return Container(
      // color: Colors.yellow,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 100,
              // color: Colors.blue,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                    ),
                    child: DSFilePicker(
                      fileType: FileType.image,
                      cellWidth: 100,
                      max: 1,
                      column: 1,
                      fileList: [liveImage],
                      addBuilder:
                          (BuildContext context, Size size, Function action) {
                        return DSTouchable(
                          onPress: () {
                            action();
                          },
                          child: imageOrVideoPlaceholderView(),
                        );
                      },
                      callBack: (value) {
                        print('print 19:45: ${value}');
                        // _startController.liveImage = value.toString();
                        // _startController.auditUrl = value.toString();
                        // _startController.textOrImgChange = true;
                      },
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: DSText(
                      data: "审核中",
                      style: TextStyle(
                        color: Colors.blue,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                child: Column(
                  children: [
                    TextField(
                      autofocus: false,
                      autocorrect: false,
                      enableSuggestions: false,
                      scrollPadding: EdgeInsets.zero,
                      style: CustomTheme.title3.copyWith(color: Colors.white),
                      controller: _liveTextCtrl,
                      decoration: InputDecoration(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 0),
                        hintText: '请输入直播间昵称',
                        hintStyle:
                            CustomTheme.title3.copyWith(color: Colors.white),
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                      ),
                      buildCounter: (
                        BuildContext context, {
                        required int currentLength,
                        required int? maxLength,
                        required bool isFocused,
                      }) =>
                          null,
                      maxLength: 10,
                      onChanged: (val) {
                        _startController.liveText = val;
                        _startController.textOrImgChange = true;
                      },
                      // onChanged: _handlePhoneChange,
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 图片或者视频占位视图
  Widget imageOrVideoPlaceholderView({String? type = "image"}) {
    return Container(
      // width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
      // height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
      width: 88,
      height: 88,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.blue,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.image_outlined,
            color: Colors.blue,
          ),
          SizedBox(
            height: 5,
          ),
          DSText(
            data: "图片",
            style: TextStyle(
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }
}
