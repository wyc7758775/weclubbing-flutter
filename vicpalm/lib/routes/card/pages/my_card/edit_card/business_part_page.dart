import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/split_line_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/my_card/edit_card/basic/title_view_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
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

  bool isRecording = false;

  late Future<void> Function() cancel;

  void reset(TapUpDetails details) {
    // if (cancel != null) {
    //   cancel();
    // }
  }

  void parser(TapDownDetails details) {
    // DSOverlay.showEnhancedWidget(
    //   builder: (onCancel) {
    //     cancel = onCancel;
    //     return DSTouchable(
    //       onPress: () {
    //         onCancel();
    //       },
    //       child: Container(
    //         color: Colors.red,
    //         width: 100,
    //         height: 100,
    //       ),
    //     );
    //   },
    // );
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
          Row(
            children: [
              Image.network(
                CardCommon.imgUrlOne,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              if (isRecording)
                Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: DSBubble(
                        arrow: DSBubbleArrow.leftCenter,
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 10,
                            right: 50,
                          ),
                          child: Row(
                            children: const [
                              Icon(
                                Icons.rss_feed,
                                size: 20,
                              ),
                              DSText(data: '20'),
                            ],
                          ),
                        ),
                      ),
                    ),
                    DSText(
                      data: "重新录音",
                      style: TextStyle(
                        color: DSColors.blue,
                      ),
                    ),
                  ],
                )
              else
                GestureDetector(
                  onTapUp: reset,
                  onTapDown: parser,
                  onDoubleTap: () {
                    print('print 11:04:}');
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
          ),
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
                              requestType: RequestType.video,
                            );
                            if (assets != null) {
                              // _liveRoomSettingsController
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
                              enableRecording: true,
                              onlyEnableRecording: true,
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
            child: Wrap(
              runSpacing: 16,
              alignment: WrapAlignment.spaceBetween,
              children: List.generate(6, (index) {
                return Image.network(
                  CardCommon.imgUrlOne,
                  width: (MediaQuery.of(context).size.width - 16 * 4) / 3,
                  height: (MediaQuery.of(context).size.width - 16 * 4) / 3,
                  fit: BoxFit.cover,
                );
              }).toList(),
            ),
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
}
