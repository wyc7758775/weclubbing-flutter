import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 企业等级，企业类型，就是花钱买的那个入驻自控什么的那些东西的图片
class MerchantTypeImage extends StatefulWidget {
  ///
  const MerchantTypeImage(
      {Key? key, required this.merchantType, this.height = 15, this.width})
      : super(key: key);

  /// 企业code
  final String merchantType;

  /// 显示高
  final double? height;

  /// 显示宽
  final double? width;

  @override
  _MerchantTypeImageState createState() => _MerchantTypeImageState();
}

class _MerchantTypeImageState extends State<MerchantTypeImage> {
  final imageUlr = "".obs;

  @override
  void initState() {
    super.initState();
    // final Image image = Image.network(
    //     "https://oss.vicpalm.com/static/weclubbing/checkin/img/${widget.merchantType}/icon.png");
    // image.image
    //     .resolve(const ImageConfiguration())
    //     .addListener(ImageStreamListener(
    //   (ImageInfo info, bool _) {
    //     imageUlr(
    //         "https://oss.vicpalm.com/static/weclubbing/checkin/img/${widget.merchantType}/icon.png");
    //   },
    // ));
  }

  @override
  Widget build(BuildContext context) {
    return Image.network(
      "https://oss.vicpalm.com/static/weclubbing/checkin/img/${widget.merchantType}/icon.png",
      height: widget.height,
      width: widget.width,
      fit: BoxFit.cover,
    );
  }
}
