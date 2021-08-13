import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/split_line_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_plugin_record/const/response.dart';
import 'package:flutter_plugin_record/flutter_plugin_record.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

import 'dart:math';

/// create by 韦斌 on 2021/7/28 11:21
/// 说明: 商务名片部分item
class BusinessPartPage extends StatefulWidget {
  /// 构造函数
  const BusinessPartPage({Key? key}) : super(key: key);

  @override
  _BusinessPartPageState createState() => _BusinessPartPageState();
}

class _BusinessPartPageState extends State<BusinessPartPage> {
  /// 控制器
  final _businessPartController = Get.put(BusinessPartController());

  final _editCardController = Get.find<EditCardController>();

  bool isRecording = false;

  late Future<void> Function() cancel;

  /// 音频录制
  FlutterPluginRecord recordPlugin = FlutterPluginRecord();

  @override
  void initState() {
    super.initState();

    // ///初始化方法的监听
    // recordPlugin.responseFromInit.listen((data) {
    //   if (data) {
    //     print("初始化成功");
    //   } else {
    //     print("初始化失败");
    //   }
    // });

    recordPlugin.initRecordMp3();

    /// 开始录制或结束录制的监听
    recordPlugin.response.listen((data) {
      if (data.msg == "onStop") {
        ///结束录制时会返回录制文件的地址方便上传服务器
        // print("onStop  文件路径" + data.path!);
        // filePath = data.path;

        // _businessPartController.filePath = data.path!;
        _businessPartController.fileData = data;
        // print("onStop  时长 " + data.audioTimeLength.toString());
      } else if (data.msg == "onStart") {
        print("onStart --");
      } else {
        // print("--" + data.msg);
      }
    });

    recordPlugin.responsePlayStateController.listen((data) {
      print("播放路径   " + data.playPath);
      print("播放状态   " + data.playState);
      if (data.playState == 'complete') {
        _businessPartController.isPlay = false;
      }
    });
  }

  /// 语音介绍
  Widget voiceIntroductionView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "语音介绍",
          ),
          Obx(() {
            return Row(
              children: [
                Image.network(
                  _editCardController.avatar,
                  width: 50,
                  height: 50,
                  fit: BoxFit.cover,
                ),
                if (_businessPartController.fileData.path != null &&
                    _businessPartController.fileData.audioTimeLength != 0)
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: GestureDetector(
                          onTap: () async {
                            if (_businessPartController.isPlay) {
                              recordPlugin.stopPlay();
                              _businessPartController.isPlay = false;
                            } else {
                              recordPlugin.play();
                              _businessPartController.isPlay = true;
                            }
                          },
                          child: DSBubble(
                            arrow: DSBubbleArrow.leftCenter,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 10,
                                right: 50,
                              ),
                              child: Row(
                                children: [
                                  if (_businessPartController.isPlay)
                                    const DSLoadingTheme(
                                      data: DSLoadingThemeData(
                                        loadingSize: 15,
                                      ),
                                      child: Padding(
                                        padding: EdgeInsets.only(right: 10),
                                        child: DSLoading(),
                                      ),
                                    )
                                  else
                                    Transform.rotate(
                                      angle: pi / 2,
                                      child: const Icon(
                                        Icons.wifi,
                                        size: 15,
                                      ),
                                    ),
                                  DSText(
                                    data: _businessPartController
                                        .fileData.audioTimeLength!
                                        .toStringAsFixed(1),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      DSTouchable(
                        onPress: () {
                          _businessPartController.fileData = RecordResponse();
                        },
                        child: DSText(
                          data: "重新录音",
                          style: TextStyle(
                            color: DSColors.blue,
                          ),
                        ),
                      ),
                    ],
                  )
                else
                  GestureDetector(
                    onLongPressStart: (LongPressStartDetails details) async {
                      cancel = DSOverlay.showAnimationWidget(
                        animationDuration: const Duration(milliseconds: 200),
                        animationReverseDuration:
                            const Duration(milliseconds: 200),
                        // maskAnimation: maskAnimation,
                        contentAnimation: (
                          AnimationController controller,
                          DSOverlayFutureFunc cancelFunc,
                          Widget child,
                        ) {
                          Widget _child = child;
                          _child = DSOverlaySlideUpDownAnimation(
                              controller, cancelFunc, _child);
                          _child = Align(
                            child: _child,
                          );

                          return _child;
                        },
                        groupKey: "shareCardKey",
                        backButtonBehavior: DSOverlayBackButtonBehavior.close,
                        allowClick: false,
                        clickClose: true, // 点击遮罩关闭
                        crossPage: false,
                        onlyOne: true,
                        enableKeyboardSafeArea: false,
                        builder: (c) {
                          return Container(
                            width: MediaQuery.of(context).size.width / 2,
                            height: MediaQuery.of(context).size.width / 2,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.mic_none,
                                  color: DSColors.color_9E,
                                  size: 60,
                                ),
                                // Container(
                                //   color: Colors.blue,
                                //   height: 60,
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     mainAxisAlignment: MainAxisAlignment.end,
                                //     children: List.generate(6, (index) {
                                //       return Container(
                                //         width: (20 * (6 - index)).toDouble(),
                                //         height: 5,
                                //         margin: const EdgeInsets.only(top: 5),
                                //         color: Colors.red,
                                //       );
                                //     }).toList(),
                                //   ),
                                // ),
                              ],
                            ),
                          );
                        },
                      );
                      recordPlugin.start();
                    },
                    onLongPressEnd: (LongPressEndDetails details) async {
                      await cancel();
                      recordPlugin.stop();
                    },
                    child: Container(
                      margin: const EdgeInsets.only(
                        left: 10,
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: DSColors.color_9E.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.mic_none,
                            color: DSColors.color_9E,
                            size: 20,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          DSText(
                            data: "按住说话",
                            style: TextStyle(
                              color: DSColors.color_9E,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
              ],
            );
          }),
          Container(
            margin: const EdgeInsets.only(top: 20),
            width: MediaQuery.of(context).size.width,
            height: 1,
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  /// 个性签名
  Widget signatureView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "个性签名",
          ),
          Obx(
            () => DSFieldTheme(
              data: DSFieldThemeData(
                // areaColor: Colors.orangeAccent,
                // areaPadding: 0,
                paddingHorizontal: 0,
                // paddingVertical: 0,
              ),
              child: DSField(
                hint: "请输入个性签名...",
                type: DSFieldType.area,
                maxLength: 40,
                showMax: true,
                value: _businessPartController.signature,
                change: (value) {
                  _businessPartController.signature = value;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 视频介绍
  Widget videoIntroductionView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "视频介绍",
          ),
          const DSText(data: "视频长度不能小于5秒或者大于5分钟"),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),
            child: DSTouchable(
              onPress: () async {
                // Navigator.of(context).pop();
                final List<AssetEntity>? assets = await AssetPicker.pickAssets(
                  context,
                  maxAssets: 1,
                  requestType: RequestType.video,
                  filterOptions: FilterOptionGroup(
                    videoOption: const FilterOption(
                      durationConstraint: DurationConstraint(
                        min: Duration(seconds: 5),
                        max: Duration(minutes: 5),
                      ),
                    ),
                  ),
                );
                if (assets != null) {
                  _editCardController.createOssStsUploadWithFile(
                    assets,
                    type: "video",
                  );
                }
              },
              child: Image.network(
                CardCommon.imgUrlOne,
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Obx(
            () => DSFieldTheme(
              data: DSFieldThemeData(
                // areaColor: Colors.orangeAccent,
                // areaPadding: 0,
                paddingHorizontal: 0,
                // paddingVertical: 0,
              ),
              child: DSField(
                hint: "请输入视频...",
                type: DSFieldType.area,
                maxLength: 140,
                showMax: true,
                value: _businessPartController.videoIntroduction,
                change: (value) {
                  _businessPartController.videoIntroduction = value;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget placeholderView() {
    return DSTouchable(
      onPress: () async {
        final List<AssetEntity>? assets = await AssetPicker.pickAssets(
          context,
          selectedAssets: _editCardController.pictureAlbumList,
          maxAssets: 6,
        );
        if (assets != null) {
          _editCardController.createOssStsUploadWithFile(
            assets,
            type: "image",
          );
        }
      },
      child: Container(
        width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
        height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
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
      ),
    );
  }

  ///
  List<Widget> handleBgShowList() {
    final List<Widget> viewList = [];

    for (int i = 0; i < _editCardController.pictureAlbumList.length; i++) {
      viewList.add(
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Stack(
            children: [
              Image(
                image: AssetEntityImageProvider(
                  _editCardController.pictureAlbumList[i],
                  isOriginal: false,
                ),
                width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
                height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
                fit: BoxFit.cover,
              ),
              Positioned(
                right: 0,
                child: DSTouchable(
                  onPress: () {
                    _editCardController.pictureAlbumList.removeAt(i);
                  },
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.black12,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(10),
                      ),
                    ),
                    child: const Icon(
                      Icons.close,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (viewList.length == 1 || viewList.length == 4) {
      viewList.add(placeholderView());
      viewList.add(SizedBox(
        width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
        height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
      ));
    } else if (viewList.length == 2 ||
        viewList.length == 3 ||
        viewList.length == 5) {
      viewList.add(placeholderView());
    }

    if (_editCardController.pictureAlbumList.isEmpty) {
      viewList.add(placeholderView());
    }

    return viewList;
  }

  /// 图片相册
  Widget pictureAlbumView() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TitleView(
            text: "图片相册",
          ),
          const DSText(data: "图片尺寸不能大于5M,最多仅能上传6张 (图片规范)"),
          Container(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),
            width: MediaQuery.of(context).size.width,
            child: Obx(() {
              return Wrap(
                runSpacing: 16,
                alignment: WrapAlignment.spaceBetween,
                children: handleBgShowList(),
              );
            }),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SplitLinePage(),
        voiceIntroductionView(),
        signatureView(),
        const SplitLinePage(),
        videoIntroductionView(),
        const SplitLinePage(),
        pictureAlbumView(),
      ],
    );
  }

  @override
  void dispose() {
    recordPlugin.stopPlay();
    recordPlugin.dispose();
    super.dispose();
  }
}
