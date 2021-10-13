import 'package:aliyun_oss/aliyun_oss.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/edit_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/split_line_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/play_voice_loading.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/aliyun_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/ds_file_picker/ds_file_picker.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_plugin_record/const/response.dart';
import 'package:flutter_plugin_record/flutter_plugin_record.dart';
import 'package:wechat_assets_picker/wechat_assets_picker.dart';
import 'package:wechat_camera_picker/wechat_camera_picker.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/field/field.dart';
import 'package:weclubbing_design/widgets/field/field_theme.dart';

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

  // List<FileInfo> videoList = [];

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
        AliyunController().upload(
          data.path!,
          AliyunListener(
            onError: (String uploadId, String error) {},
            onProgress: (String uploadId, int done, int total) {},
            onSuccess: (String uploadId, String url, String objectKey) {
              _editCardController.voiceUrl = url;
              // _voiceUrl(url);
            },
            onCreate: (String uploadId) {},
          ),
        );
        // print("onStop  文件路径" + data.path!);
        // filePath = data.path;

        // _businessPartController.filePath = data.path!;
        _businessPartController.fileData = data;
        _editCardController.voiceResources = data;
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
        // globalKey.currentState!.handlePress();
      }
    });

    ///录制过程监听录制的声音的大小 方便做语音动画显示图片的样式
    recordPlugin.responseFromAmplitude.listen((data) {
      var voiceData = double.parse(data.msg!);
      var tempVoice = "";
      if (voiceData > 0 && voiceData < 0.1) {
        tempVoice = "images/voice_volume_2.png";
        _businessPartController.amplitude = "2";
      } else if (voiceData > 0.2 && voiceData < 0.3) {
        tempVoice = "images/voice_volume_3.png";
        _businessPartController.amplitude = "3";
      } else if (voiceData > 0.3 && voiceData < 0.4) {
        tempVoice = "images/voice_volume_4.png";
        _businessPartController.amplitude = "4";
      } else if (voiceData > 0.4 && voiceData < 0.5) {
        tempVoice = "images/voice_volume_5.png";
        _businessPartController.amplitude = "5";
      } else if (voiceData > 0.5 && voiceData < 0.6) {
        tempVoice = "images/voice_volume_6.png";
        _businessPartController.amplitude = "6";
      } else if (voiceData > 0.6 && voiceData < 0.7) {
        tempVoice = "images/voice_volume_7.png";
        _businessPartController.amplitude = "7";
      } else if (voiceData > 0.7 && voiceData < 1) {
        tempVoice = "images/voice_volume_7.png";
        _businessPartController.amplitude = "7";
      }
      // setState(() {
      //   voiceIco = tempVoice;
      //   if (overlayEntry != null) {
      //     overlayEntry.markNeedsBuild();
      //   }
      // });
    });
  }

  /// 处理振幅
  Widget handleAmplitude() {
    const double height = 60;

    return Container(
      color: Colors.blue,
      height: height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.end,
        children: List.generate(6, (index) {
          return Container(
            width: 10 + (10 * (6 - index) * 0.2),
            height: (height / 6) / 2,
            margin: const EdgeInsets.only(top: 5),
            color: Colors.orange,
          );
        }).toList(),
      ),
    );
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
                if (_editCardController.avatar.isNotEmpty)
                  Image.network(
                    _editCardController.avatar,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  )
                else
                  Container(),
                if ((_businessPartController.fileData.path != null &&
                        _businessPartController.fileData.audioTimeLength !=
                            0) ||
                    _editCardController.voiceUrl.isNotEmpty)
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
                              if (_editCardController.voiceUrl.isNotEmpty) {
                                recordPlugin.playByPath(
                                  _editCardController.voiceUrl,
                                  "url",
                                );
                              } else {
                                recordPlugin.playByPath(
                                  _editCardController.voiceResources.path ?? "",
                                  "file",
                                );
                              }
                              // recordPlugin.play();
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
                                  /// 播放效果
                                  PlayVoiceLoading(
                                    isPlays: _businessPartController.isPlay,
                                    size: const Size(15, 15),
                                  ),
                                  // DSText(
                                  //   data: "${_editCardController.voiceUrl}",
                                  // ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 5),
                                    child: DSText(
                                      data: _editCardController
                                              .voiceUrl.isNotEmpty
                                          ? '网络链接'
                                          : _businessPartController
                                              .fileData.audioTimeLength!
                                              .toStringAsFixed(1),
                                    ),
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
                          _editCardController.voiceResources = RecordResponse();
                          _editCardController.voiceUrl = "";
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
                                Obx(() {
                                  return Text(
                                    _businessPartController.amplitude,
                                  );
                                }),
                                // handleAmplitude(),
                                // Container(
                                //   color: Colors.blue,
                                //   height: 60,
                                //   child: Column(
                                //     crossAxisAlignment:
                                //         CrossAxisAlignment.start,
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
                value: _editCardController.signature,
                change: (value) {
                  _editCardController.signature = value;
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
          // Padding(
          //   padding: const EdgeInsets.symmetric(
          //     vertical: 10,
          //   ),
          //   child: Obx(() {
          //     return _editCardController.videoResourceList.isNotEmpty
          //         ? imageOrVideoExhibitView(
          //             type: "video",
          //             entity: _editCardController.videoResourceList[0],
          //             onDeletePress: () {
          //               _editCardController.videoResourceList.removeAt(0);
          //             },
          //           )
          //         : DSTouchable(
          //             onPress: () async {
          //               // Navigator.of(context).pop();
          //               final List<AssetEntity>? assets =
          //                   await AssetPicker.pickAssets(
          //                 context,
          //                 maxAssets: 1,
          //                 requestType: RequestType.video,
          //                 filterOptions: FilterOptionGroup(
          //                   videoOption: const FilterOption(
          //                     durationConstraint: DurationConstraint(
          //                       min: Duration(seconds: 5),
          //                       max: Duration(minutes: 5),
          //                     ),
          //                   ),
          //                 ),
          //               );
          //               if (assets != null) {
          //                 _editCardController.createOssStsUploadWithFile(
          //                   assets,
          //                   type: "video",
          //                 );
          //               }
          //             },
          //             child: imageOrVideoPlaceholderView(type: "video"),
          //           );
          //   }),
          // ),
          // AliyunOssUploader(
          //   controller: _editCardController.controller[0],
          //   props: DSUploaderProps(
          //     // gutter: 0,
          //     columnNum: 1,
          //     showUploadWhenMaxCount: false,
          //     value: [],
          //     maxCount: 1,
          //     uploadWidget: imageOrVideoPlaceholderView(type: "video"),
          //     gridThemeData: const DSGridThemeData(
          //       itemHeight: 100,
          //       itemContentSpacer: 10,
          //     ),
          //   ),
          //   onRemove: (value, item) {
          //     _editCardController.videoUrl = "";
          //   },
          //   onChangeItem: (value, index) {
          //     if (value.url != null) {
          //       _editCardController.videoUrl = value.url!;
          //       print('print 15:50: ${value.url}');
          //     }
          //   },
          // ),
          Obx(() {
            return Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 10,
              ),
              child: DSFilePicker(
                fileType: FileType.video,
                cellWidth: 100,
                addBuilder: (BuildContext context, Size size, Function action) {
                  return DSTouchable(
                    onPress: () {
                      action();
                    },
                    child: imageOrVideoPlaceholderView(type: "video"),
                  );
                },
                fileList: _editCardController.videoUrl.isEmpty
                    ? []
                    : [_editCardController.videoUrl],
                callBack: (value) {
                  // videoList = value;
                  //
                  // bool match = true;
                  //
                  // for (final temp in videoList) {
                  //   if (temp.state != 0) {
                  //     match = false;
                  //   }
                  // }
                  //
                  // if (!match) {
                  //   DSToast.show("未上传完成");
                  //   return;
                  // }

                  // _editCardController.videoUrl = value[0];
                },
              ),
            );
          }),

          Obx(
            () => DSFieldTheme(
              data: DSFieldThemeData(
                // areaColor: Colors.orangeAccent,
                // areaPadding: 0,
                paddingHorizontal: 0,
                // paddingVertical: 0,
              ),
              child: DSField(
                hint: "视频介绍",
                type: DSFieldType.area,
                maxLength: 140,
                showMax: true,
                value: _editCardController.videoDesc,
                change: (value) {
                  _editCardController.videoDesc = value;
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 图片或者视频占位视图
  Widget imageOrVideoPlaceholderView({String? type = "image"}) {
    return Container(
      // width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
      // height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: Colors.blue,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            type == "image" ? Icons.image_outlined : Icons.video_call_outlined,
            color: Colors.blue,
          ),
          const SizedBox(
            height: 5,
          ),
          DSText(
            data: type == "image" ? "图片" : "视频",
            style: const TextStyle(
              color: Colors.blue,
            ),
          ),
        ],
      ),
    );
  }

  /// 图片或视频展示视图
  Widget imageOrVideoExhibitView({
    required AssetEntity entity,
    String? type = "image",
    Function()? onDeletePress,
    Function()? onItemPress,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Stack(
        children: [
          Image(
            image: AssetEntityImageProvider(
              entity,
              isOriginal: false,
            ),
            width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
            height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
            fit: BoxFit.cover,
          ),
          Positioned(
            right: 0,
            child: DSTouchable(
              onPress: onDeletePress,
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
          if (type == "video")
            Positioned(
              left: 0,
              right: 0,
              top: 0,
              bottom: 0,
              child: Icon(
                Icons.play_circle_outline,
                color: Colors.white,
                size: (MediaQuery.of(context).size.width - 16 * 4) / 9,
              ),
            ),
        ],
      ),
    );
  }

  /// 图片占位视图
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
      child: imageOrVideoPlaceholderView(),
    );
  }

  /// 处理图片不足时添加占位图
  List<Widget> handleBgShowList() {
    final List<Widget> viewList = [];

    for (int i = 0; i < _editCardController.pictureAlbumList.length; i++) {
      viewList.add(
        imageOrVideoExhibitView(
          entity: _editCardController.pictureAlbumList[i],
          onDeletePress: () {
            _editCardController.pictureAlbumList.removeAt(i);
          },
        ),
        // ClipRRect(
        //   borderRadius: BorderRadius.circular(10),
        //   child: Stack(
        //     children: [
        //       Image(
        //         image: AssetEntityImageProvider(
        //           _editCardController.pictureAlbumList[i],
        //           isOriginal: false,
        //         ),
        //         width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
        //         height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
        //         fit: BoxFit.cover,
        //       ),
        //       Positioned(
        //         right: 0,
        //         child: DSTouchable(
        //           onPress: () {
        //             _editCardController.pictureAlbumList.removeAt(i);
        //           },
        //           child: Container(
        //             decoration: const BoxDecoration(
        //               color: Colors.black12,
        //               borderRadius: BorderRadius.only(
        //                 bottomLeft: Radius.circular(10),
        //               ),
        //             ),
        //             child: const Icon(
        //               Icons.close,
        //               color: Colors.white,
        //             ),
        //           ),
        //         ),
        //       ),
        //     ],
        //   ),
        // ),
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
          // Container(
          //   padding: const EdgeInsets.symmetric(
          //     vertical: 10,
          //   ),
          //   width: MediaQuery.of(context).size.width,
          //   child: Obx(() {
          //     return Wrap(
          //       runSpacing: 16,
          //       alignment: WrapAlignment.spaceBetween,
          //       children: handleBgShowList(),
          //     );
          //   }),
          // ),
          // AliyunOssUploader(
          //   controller: _editCardController.controller[1],
          //   props: DSUploaderProps(
          //     // gutter: 0,
          //     columnNum: 3,
          //     showUploadWhenMaxCount: false,
          //     value: [],
          //     maxCount: 6,
          //     uploadWidget: imageOrVideoPlaceholderView(),
          //     gridThemeData: const DSGridThemeData(
          //       itemHeight: 100,
          //       itemContentSpacer: 10,
          //     ),
          //   ),
          //   onRemove: (value, item) {},
          //   onChangeItem: (value, index) {
          //     // print('print 15:58: ${value}');
          //   },
          //   onChangeSuccess: (itemList) {
          //     final List<String> imgList = [];
          //     itemList.asMap().keys.map((index) {
          //       if ((itemList[index].url ?? "").isNotEmpty) {
          //         imgList.add(itemList[index].url!);
          //       }
          //     }).toList();
          //     _editCardController.albumUrlList = imgList;
          //   },
          // ),
          Padding(
            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),
            child: DSFilePicker(
              fileType: FileType.image,
              cellWidth: 100,
              max: 6,
              addBuilder: (BuildContext context, Size size, Function action) {
                return DSTouchable(
                  onPress: () {
                    action();
                  },
                  child: imageOrVideoPlaceholderView(),
                );
              },
              fileList: _editCardController.albumUrlList.isEmpty
                  ? []
                  : _editCardController.albumUrlList,
              callBack: (value) {
                // _editCardController.albumUrlList = value;
              },
            ),
          )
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
