import 'dart:math';

import 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';
import 'package:extended_image/extended_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

// export 'package:com_weclubbing_vicpalm/routes/base/constants/page_keys.dart';

/// 图片数组预览
class SimplePhotoProps {
  ///
  const SimplePhotoProps({required this.images, this.index});

  /// 图片数组
  final List<String> images;

  /// 当前点击图片数组的索引值
  final int? index;
}

// @GetXRouteGetPage(name: BasePageKeys.simpleImagesPreview, transition: 'fade')

/// 图片数组预览
class SimplePhoto extends StatefulWidget {
  /// 初始化
  const SimplePhoto({Key? key, required this.props}) : super(key: key);

  ///
  final SimplePhotoProps props;
  @override
  _SimplePhotoState createState() => _SimplePhotoState();
}

class _SimplePhotoState extends State<SimplePhoto> {
  // final _props = Get.arguments as SimplePhotoViewDemoProps;
  SimplePhotoProps get _props => widget.props;

  Color slideBackgroundHandle(
    Offset offset,
    Size pageSize,
  ) {
    double opacity = 0.0;
    opacity = offset.distance /
        (Offset(pageSize.width, pageSize.height).distance / 2.0);
    return Colors.black.withOpacity(min(1.0, max(1.0 - opacity, 0.0)));
  }

  @override
  Widget build(BuildContext context) {
    if (_props.images.isEmpty) {
      return const SizedBox.shrink();
    }
    return ExtendedImageSlidePage(
      slideAxis: SlideAxis.both,
      slideType: SlideType.onlyImage,
      slidePageBackgroundHandler: slideBackgroundHandle,
      child: ExtendedImageGesturePageView.builder(
        controller: ExtendedPageController(
          initialPage: _props.index ?? 0,
          pageSpacing: 50,
        ),
        itemCount: _props.images.length,
        itemBuilder: (BuildContext context, int index) {
          return ExtendedImage.network(
            _props.images[index],
            fit: BoxFit.contain,
            mode: ExtendedImageMode.gesture,
            enableSlideOutPage: true,
            initGestureConfigHandler: (ExtendedImageState state) {
              return GestureConfig(
                //you must set inPageView true if you want to use ExtendedImageGesturePageView
                inPageView: true,
                initialScale: 1.0,
                maxScale: 5.0,
                animationMaxScale: 6.0,
                initialAlignment: InitialAlignment.center,
              );
            },
          );
        },
      ),
    );
  }
}
