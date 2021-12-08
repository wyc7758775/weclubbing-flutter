import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_push_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/live/models/live_push_prepares_entity.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';

import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';

/// 跳转预播详情界面路由参数
class LivePushPrepareDetailsProps {
  /// 构造
  LivePushPrepareDetailsProps({
    required this.pageType,
    this.prepareItem,
  });

  /// 预播详情
  final LivePushPreparesList? prepareItem;

  /// 页面类型
  final String pageType;
}

/// 直播-主播端-预播详情
@GetXRouteGetPage(
    name: LivePageKeys.livePushPrepareDetails, binding: LivePushBinding)
class LivePushPrepareDetailsPage extends StatefulWidget {
  ///
  const LivePushPrepareDetailsPage({Key? key}) : super(key: key);

  @override
  _LivePushPrepareDetailsPageState createState() =>
      _LivePushPrepareDetailsPageState();
}

class _LivePushPrepareDetailsPageState
    extends State<LivePushPrepareDetailsPage> {
  /// 控制器
  final _livePushController = Get.find<LivePushController>();

  /// 预播详情标题
  late String livePushPrepareTitle = '';

  /// 预播详情图片
  late String livePushPrepareImage = '';

  /// 预播详情时间
  late Duration livePushPrepareTime =
      DateTime.now().millisecondsSinceEpoch.milliseconds;

  late String pageType = '';

  /// 预播标题控制器
  final _livePushPrepareTextCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final _props = Get.arguments as LivePushPrepareDetailsProps;
    pageType = _props.pageType;
    if (pageType == 'editor' && _props.prepareItem != null) {
      livePushPrepareTitle = _props.prepareItem!.title.toString();
      _livePushPrepareTextCtrl.text = livePushPrepareTitle;
      livePushPrepareImage = _props.prepareItem!.bgUrl.toString();
      if (_props.prepareItem!.beginTime != null) {
        livePushPrepareTime = Duration(seconds: _props.prepareItem!.beginTime!);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: DSNavBar(
        titleText: pageType == 'add' ? '新增预播' : '编辑预播',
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
            height: 30,
          ),
          livePushPrepareTimeWidget(),
          const SizedBox(
            height: 30,
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: DSButton(
              text: '保存',
              type: DSButtonType.primary,
              size: DSButtonSize.large,
              mainAxisSize: MainAxisSize.max,
              onPress: () {
                if (pageType == 'add') {
                  final _liveStartController =
                      Get.find<LiveStartPushController>();
                  final getAddPrepare =
                      _livePushController.getLoadAddandEditorPrepare(
                          title: livePushPrepareTitle,
                          bgUrl: livePushPrepareImage,
                          beginTime: livePushPrepareTime.inSeconds,
                          chatroomId: _liveStartController.chatroomData.id);
                  if (getAddPrepare != null) {
                    /// 新增成功
                    Get.back<void>();
                  }
                } else {
                  final _props = Get.arguments as LivePushPrepareDetailsProps;
                  if (_props.prepareItem != null &&
                      _props.prepareItem!.id != null) {
                    final getEditorPrepare =
                        _livePushController.getLoadAddandEditorPrepare(
                            title: livePushPrepareTitle,
                            bgUrl: livePushPrepareImage,
                            beginTime: livePushPrepareTime.inSeconds,
                            id: _props.prepareItem!.id.toString());
                    if (getEditorPrepare != null) {
                      /// 编辑成功
                      Get.back<void>();
                    }
                  }
                }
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
          controller: _livePushPrepareTextCtrl,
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
            livePushPrepareTitle = val;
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
            fileList: livePushPrepareImage != '' ? [livePushPrepareImage] : [],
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
              livePushPrepareImage = value.first.url.toString();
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

  Widget livePushPrepareTimeWidget() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "开播时间",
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
          height: 48,
          decoration: BoxDecoration(
            color: DSColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: Colors.grey,
            ),
          ),
          child: DSTouchable(
            onPress: () {
              DSDatetimePicker.show(
                  visibleItemCount: 6,
                  defaultDate: livePushPrepareTime.dateTime,
                  type: DSDatetimePickerType.dateTime,
                  onConfirm: (value) {
                    setState(() {
                      livePushPrepareTime =
                          value.millisecondsSinceEpoch.milliseconds;
                    });
                  });
            },
            child: Row(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      const SizedBox(
                        width: 12,
                      ),
                      Text(
                        livePushPrepareTime.dateTime
                            .format(format: 'yyyy-MM-dd HH:mm'),
                        style: TextStyle(
                          color: DSColors.black,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        )
      ],
    );
  }
}
