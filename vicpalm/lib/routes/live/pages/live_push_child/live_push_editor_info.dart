import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 直播-主播端-预播详情
@GetXRouteGetPage(
    name: LivePageKeys.livePushEditorInfoPage, binding: LiveStartBinding)
class LivePushEditorInfoPage extends StatefulWidget {
  ///
  const LivePushEditorInfoPage({Key? key}) : super(key: key);

  @override
  _LivePushEditorInfoPageState createState() => _LivePushEditorInfoPageState();
}

class _LivePushEditorInfoPageState extends State<LivePushEditorInfoPage> {
  /// 控制器
  final _liveStartPushController = Get.find<LiveStartPushController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DSNavBar(
        titleText: '直播间开播信息',
      ),
      body: _getContent(context),
    );
  }

  Widget _getContent(BuildContext context) {
    return SingleChildScrollView(
        child: Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          livePushPrepareTitleWidget(),
          const SizedBox(
            height: 30,
          ),
          livePushPrepareImageWidget(),
          const SizedBox(
            height: 45,
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: DSButton(
              text: '保存',
              type: DSButtonType.primary,
              size: DSButtonSize.large,
              mainAxisSize: MainAxisSize.max,
              onPress: () {
                _liveStartPushController.requestUpdateChatroomInfo();
              },
            ),
          ),
        ],
      ),
    ));
  }

  Widget livePushPrepareTitleWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(
          height: 21,
        ),
        const Text(
          "直播间标题",
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(
          height: 16,
        ),
        TextField(
          autofocus: false,
          autocorrect: false,
          enableSuggestions: false,
          scrollPadding: EdgeInsets.zero,
          keyboardType: TextInputType.number,
          style: CustomTheme.title3.copyWith(color: Colors.black),
          controller: TextEditingController()
            ..text = _liveStartPushController.liveText,
          decoration: InputDecoration(
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 0),
            hintText: '请输入直播间昵称',
            hintStyle: CustomTheme.title3.copyWith(color: Colors.grey),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5.0),
                borderSide: const BorderSide()),
            enabledBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
            focusedBorder: const OutlineInputBorder(
              borderSide: BorderSide(color: Colors.grey),
            ),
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
            _liveStartPushController.liveText = val;
          },
          // onChanged: _handlePhoneChange,
        ),
        const SizedBox(
          height: 12,
        ),
        const Text(
          "如不设置标题，则默认显示历史标题",
          style: TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget livePushPrepareImageWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "直播间封面",
          style: TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(
          height: 16,
        ),
        Container(
          child: DSFilePicker(
            fileType: FileType.image,
            cellWidth: 100,
            max: 1,
            column: 1,
            fileList: _liveStartPushController.liveImage != ''
                ? [_liveStartPushController.liveImage]
                : [],
            addBuilder: (BuildContext context, Size size, Function action) {
              return DSTouchable(
                onPress: () {
                  action();
                },
                child: imageOrVideoPlaceholderView(),
              );
            },
            callBack: (value) {
              print('print 4:30: ${value.first.url}');
              _liveStartPushController.liveImage = value.first.url.toString();
            },
          ),
        ),
        const SizedBox(
          height: 12,
        ),
        const Text(
          "如不上传直播间封面图，则默认显示历史封面图",
          style: TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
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
