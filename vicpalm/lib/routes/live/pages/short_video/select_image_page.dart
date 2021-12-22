import 'dart:ui';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/controllers/live_start_short_video_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/live/bindings/bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/live/constants/short_video_page_keys.dart';

/// 短视频选择封面
@GetXRouteGetPage(
    name: LiveShortVideoPageKeys.selectImagePage, binding: ShortVoidBinding)
class SelectImagePage extends StatelessWidget {
  ///
  SelectImagePage({Key? key}) : super(key: key);

  ///
  final controller = Get.find<LiveStartShortVideoController>();

  ///
  final imageIndex = 0.obs;

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "更换封面",
        leadingColor: Colors.white,
        appBarColor: const Color.fromARGB(255, 17, 27, 52),
        titleStyle: context.t16.color_white(context),
        backgroundColor: const Color.fromARGB(255, 17, 27, 52),
        body: Column(
          children: [
            Expanded(
                child: Center(
              child: Container(
                margin: const EdgeInsets.all(12),
                child: Obx(() => DSImage.network(
                      controller.draftVideoImage,
                      width: MediaQuery.of(context).size.width - 24,
                      height: MediaQuery.of(context).size.width - 24,
                      fit: BoxFit.fitWidth,
                    )),
              ),
            )),
            bottom(),
          ],
        ));
  }

  ///  底部
  Widget bottom() {
    ///  数据
    final list = List<String>.generate(
        10,
        (i) =>
            "${controller.draftVideo}?x-oss-process=video/snapshot,t_${i * 1000},f_jpg,ar_auto");

    return Container(
      height: 200,
      width: MediaQuery.of(Get.context!).size.width,
      decoration: const BoxDecoration(
          color: Color.fromARGB(255, 98, 103, 110),
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(12.0), topLeft: Radius.circular(12.0))),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(12.0),
            height: 50,
            // width: MediaQuery.of(Get.context!).size.width - 24,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: list.length,
                itemBuilder: (context, index) {
                  return DSTouchable(
                      onPress: () {
                        imageIndex(index);
                        controller.draftVideoImage = list[index];
                      },
                      child: Obx(() => Container(
                          height: imageIndex.value == index ? 50 : 41,
                          width: imageIndex.value == index ? 50 : 41,
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: imageIndex.value == index
                                      ? DSColors.red
                                      : DSColors.white.withOpacity(0))),
                          child: DSImage.network(
                            list[index],
                            fit: BoxFit.fitWidth,
                          ))));
                }),
          ),
          Expanded(child: Container()),
          DSTouchable(
            onPress: _save,
            child: Container(
              margin: EdgeInsets.only(
                  left: 12,
                  right: 12,
                  bottom:
                      MediaQueryData.fromWindow(window).padding.bottom + 12.0),
              height: 50,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25.0),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color.fromARGB(255, 91, 188, 248),
                    Color.fromARGB(255, 47, 109, 251),
                  ],
                ),
              ),
              child: Text(
                "保存",
                style: Get.context!.t16.color_white(Get.context!),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _save() {
    Get.back<dynamic>(result: controller.draftVideoImage);
  }
}
