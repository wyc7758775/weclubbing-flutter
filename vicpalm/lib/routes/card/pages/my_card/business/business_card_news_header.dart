import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_images.dart';
import 'package:com_weclubbing_vicpalm/routes/base/pages/simple_video.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_part_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/card_details_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/play_voice_loading.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_plugin_record/flutter_plugin_record.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/image/image.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 动态列表 的 头部信息
class BusinessCardNewsHeader extends StatelessWidget {
  ///
  BusinessCardNewsHeader({Key? key, required this.cardDetails})
      : super(key: key);

  ///  商务名片控制器
  final _businessCardController = Get.find<BusinessCardController>();

  /// 音频录制
  final FlutterPluginRecord recordPlugin = FlutterPluginRecord();

  ///
  final CardInfoResponseData cardDetails;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildAudio(),
        _buildSign(),
        _buildVideo(),
        _buildAlbumUrl(context),
        _buildMerchantIntroduce()
      ],
    );
  }

  Widget _buildAudio() {
    if (cardDetails.voiceUrl == null || cardDetails.voiceUrl == '') {
      return const SizedBox.shrink();
    }

    // final player = AudioPlayer();
    // final String voiceTime = recordPlugin.
    return Obx(() => _buildContainer(
        title: '语音介绍',
        child: DSTouchable(
            onPress: () async {
              if (_businessCardController.isPlayRecord) {
                recordPlugin.stopPlay();
                _businessCardController.isPlayRecord = false;
              } else {
                recordPlugin.playByPath(
                  cardDetails.voiceUrl ?? '',
                  "url",
                );
                _businessCardController.isPlayRecord = true;
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    DSImage.network(cardDetails.merchantHeadimg ?? '',
                        width: 32,
                        height: 32,
                        fit: BoxFit.cover,
                        shape: BoxShape.rectangle,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(12))),
                    SizedBox(
                      width: Get.context!.wbSize.s8,
                    ),
                    Text(
                      '语音介绍',
                      style: Get.context!.t13,
                    )
                  ],
                ),
                Row(
                  children: [
                    Text(
                      "''3",
                      style: Get.context!.t13,
                    ),
                    SizedBox(
                      width: Get.context!.wbSize.s8,
                    ),
                    PlayVoiceLoading(
                      isPlays: _businessCardController.isPlayRecord,
                      size: const Size(15, 15),
                    ),
                  ],
                ),
              ],
            ))));
  }

  Widget _buildSign() {
    if (cardDetails.signature == null || cardDetails.signature == '') {
      return const SizedBox.shrink();
    }
    return _buildContainer(
        title: '个性签名',
        child: Row(
          children: [
            Text(
              cardDetails.signature ?? '',
              style: Get.context!.t13,
            )
          ],
        ));
  }

  ///
  Widget _buildVideo() {
    if (cardDetails.videoUrl == null || cardDetails.videoUrl == '') {
      return const SizedBox.shrink();
    }
    final String shotImg = Util.getVideoShotImg(cardDetails.videoUrl ?? '', 1);

    return _buildContainer(
        title: '视频介绍',
        child: Column(
          children: [
            Stack(
              children: [
                DSTouchable(
                    onPress: () {
                      Get.toNamed<dynamic>(BasePageKeys.simpleVideo,
                          arguments:
                              SimpleVideoProps(url: cardDetails.videoUrl));
                    },
                    child: Stack(
                      children: [
                        DSImage.network(shotImg,
                            width: double.infinity,
                            height: 200,
                            fit: BoxFit.cover,
                            shape: BoxShape.rectangle,
                            borderRadius:
                                const BorderRadius.all(Radius.circular(12))),
                        Center(
                          child: SizedBox(
                            width: double.infinity,
                            height: 200,
                            child: DSIcon(
                              icon: Iconfont.iconVideo,
                              color: Colors.white,
                              size: Get.context!.wbSize.iconSize44,
                            ),
                          ),
                        ),
                      ],
                    )),
              ],
            ),
            SizedBox(
              height: Get.context!.wbSize.s8,
            ),
            Row(
              children: [
                Text('${cardDetails.videoDesc}'),
              ],
            )
          ],
        ));
  }

  Widget _buildAlbumUrl(BuildContext context) {
    List<Widget> imagesWidget = [];
    List<String>? tempImages;
    if (cardDetails.albumUrlList != null &&
        cardDetails.albumUrlList!.isNotEmpty) {
      try {
        tempImages = json.decode(cardDetails.albumUrlList!.first).cast<String>()
            as List<String>;

        for (int i = 0; i < tempImages.length; i++) {
          imagesWidget.add(
            DSTouchable(
                onPress: () {
                  showMaterialModalBottomSheet<void>(
                      backgroundColor: Colors.transparent,
                      enableDrag: false,
                      context: context,
                      builder: (_) => SimplePhoto(
                            props: SimplePhotoProps(
                                images: tempImages ?? [], index: i),
                          ));
                },
                child: DSImage.network(
                  tempImages[i],
                  width: 156,
                  height: 156,
                  fit: BoxFit.cover,
                )),
          );
        }
      } catch (error) {
        Logger().debug(
          'albumUrlList',
          error: error,
        );
      }
    }
    if (imagesWidget.isEmpty) {
      return const SizedBox.shrink();
    }
    return _buildContainer(
        title: '图片介绍',
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: imagesWidget,
        ));
  }

  /// todo: 这里的企业介绍需要后台接口的支持
  Widget _buildMerchantIntroduce() {
    return _buildContainer(
        title: '企业介绍',
        child: Column(children: [
          DSImage.network(cardDetails.merchantHeadimg ?? '',
              width: double.infinity,
              height: 200,
              fit: BoxFit.cover,
              shape: BoxShape.rectangle,
              borderRadius: const BorderRadius.all(Radius.circular(12))),
          SizedBox(
            height: Get.context!.wbSize.s8,
          ),
          Text('这里需要胡哥新增这个字段到名片详情接口当中-${cardDetails.merchantName}')
        ]));
  }

  Widget _buildContainer({required String title, required Widget child}) {
    return Column(
      children: [
        SizedBox(
          height: Get.context!.wbSize.s12,
        ),
        Container(
          margin: EdgeInsets.symmetric(horizontal: Get.context!.wbSize.s12),
          padding: EdgeInsets.all(Get.context!.wbSize.s12),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            color: Colors.white,
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    title,
                    style: Get.context!.t16.fw700,
                  ),
                ],
              ),
              SizedBox(
                height: Get.context!.wbSize.s12,
              ),
              Center(child: child)
            ],
          ),
        ),
      ],
    );
  }
}
