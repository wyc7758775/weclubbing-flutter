import 'dart:ui' as ui;

import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/merchant_poster_template_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/share/constants/page_keys.dart';

@GetXRouteGetPage(name: SharePageKeys.merchantPosterShow)

/// 企业海报展示
class MerchantPosterShow extends StatefulWidget {
  ///
  const MerchantPosterShow({Key? key}) : super(key: key);

  @override
  _MerchantPosterShowState createState() => _MerchantPosterShowState();
}

class _MerchantPosterShowState extends State<MerchantPosterShow> {
  final postUrl = Get.arguments["poster"].toString();

  final type = Get.arguments["type"].toString();

  final bgPreviews =
      Get.arguments["bgPreviews"] as List<MerchantPosterTemplateBgPreview>;

  final ylbText = "类型：易拉宝80cm*200cm";
  final hbtText = "类型：海报贴426mm*576mm";
  final otherText = "暂无适配该类型预览,敬请期待";

  late PageController pageController;

  final indicatorIndex = 0.obs;

  final GlobalKey keys = GlobalKey();

  @override
  void initState() {
    super.initState();

    pageController = PageController(
      initialPage: 0,
      keepPage: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "制作预览",
        titleStyle: TextStyle(color: DSColors.white),
        appBarColor: Colors.transparent,
        leadingColor: DSColors.white,
        backgroundColor: DSColors.color_323a42,
        body: Stack(
          children: [
            getBG(),
            Container(
              color: DSColors.color_323a42,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  Text(
                    type == "ylb"
                        ? ylbText
                        : type == "hbt"
                            ? hbtText
                            : otherText,
                    style: TextStyle(fontSize: 14, color: DSColors.white),
                  ),
                  const SizedBox(height: 12),
                  Expanded(child: getContent()),
                  const SizedBox(height: 48),
                  Text(
                    "以上仅做展示效果",
                    style: TextStyle(color: DSColors.white, fontSize: 14),
                  ),
                  const SizedBox(height: 24),
                  DSTouchable(
                      onPress: () async {
                        await Util.save(url: postUrl);
                      },
                      child: Container(
                        height: 48,
                        margin: EdgeInsets.only(
                            bottom: MediaQueryData.fromWindow(ui.window)
                                        .padding
                                        .bottom ==
                                    0
                                ? 12
                                : MediaQueryData.fromWindow(ui.window)
                                    .padding
                                    .bottom),
                        decoration: BoxDecoration(
                          color: DSColors.primaryColor,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "保存制作图片",
                              style: TextStyle(
                                  fontSize: 14, color: DSColors.white),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ],
        ));
  }

  Widget getBG() {
    return RepaintBoundary(
      key: keys,
      child: Image.network(
        postUrl,
        width: MediaQuery.of(context).size.width,
        fit: BoxFit.fitWidth,
      ),
    );
  }

  Widget getContent() {
    return Column(
      children: [
        Expanded(
          child: PageView.builder(
            controller: pageController,
            itemCount: bgPreviews.length,
            onPageChanged: (index) {
              indicatorIndex(index);
            },
            itemBuilder: (BuildContext context, int index) {
              final item = bgPreviews[index];
              if (item.mediaName == "hbt01") {
                return getHbt1(item);
              } else if (item.mediaName == "hbt02") {
                return getHbt2(item);
              } else if (item.mediaName == "ylb01") {
                return getYlb1(item);
              } else if (item.mediaName == "ylb02") {
                return getYlb1(item);
              } else {
                return Center(
                    child: Text(
                  "暂不支持此海报预览",
                  style: TextStyle(color: DSColors.white, fontSize: 14),
                ));
              }
            },
          ),
        ),
        const SizedBox(height: 24),
        Center(
          child: Obx(() {
            return Wrap(
              spacing: 12,
              children: bgPreviews.asMap().keys.map((index) {
                return Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: index == indicatorIndex.value
                          ? DSColors.white
                          : DSColors.black6),
                );
              }).toList(),
            );
          }),
        )
      ],
    );
  }

  Widget getHbt1(MerchantPosterTemplateBgPreview item) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        final left = 0.34 * width;
        final top = 0.215 * height;
        final imageWidth = 0.306513 * width;
        final imageHeight = 0.31 * height;

        return Stack(
          children: [
            DSImage.network(
              item.url ?? "",
              width: width,
              height: height,
              fit: BoxFit.fill,
            ),
            Positioned(
                left: left,
                top: top,
                width: imageWidth,
                height: imageHeight,
                child: DSImage.network(
                  postUrl,
                  width: imageWidth,
                  height: imageHeight,
                  fit: BoxFit.fill,
                ))
          ],
        );
      },
    );
  }

  Widget getHbt2(MerchantPosterTemplateBgPreview item) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        final left = 0.42 * width;
        final top = 0.154 * height;
        final imageWidth = 0.35 * width;
        final imageHeight = 0.35 * height;

        return Stack(
          children: [
            DSImage.network(
              item.url ?? "",
              width: width,
              height: height,
              fit: BoxFit.fill,
            ),
            Positioned(
                left: left,
                top: top,
                width: imageWidth,
                height: imageHeight,
                child: DSImage.network(
                  postUrl,
                  fit: BoxFit.fill,
                ))
          ],
        );
      },
    );
  }

  Widget getYlb1(MerchantPosterTemplateBgPreview item) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        final left = 0.34 * width;
        final top = 0.22 * height;
        final imageWidth = 0.306513 * width;
        final imageHeight = 0.325 * height;

        return Stack(
          children: [
            DSImage.network(
              item.url ?? "",
              width: width,
              height: height,
            ),
            Positioned(
                left: left,
                top: top,
                width: imageWidth,
                height: imageHeight,
                child: DSImage.network(postUrl))
          ],
        );
      },
    );
  }

  Widget getYlb2(MerchantPosterTemplateBgPreview item) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        final left = 0.415 * width;
        final top = 0.168 * height;
        final imageWidth = 0.358333333333333 * width;
        final imageHeight = 0.355828220858896 * height;

        return Stack(
          children: [
            DSImage.network(
              item.url ?? "",
              width: width,
              height: height,
            ),
            Positioned(
                left: left,
                top: top,
                width: imageWidth,
                height: imageHeight,
                child: DSImage.network(postUrl))
          ],
        );
      },
    );
  }
}
