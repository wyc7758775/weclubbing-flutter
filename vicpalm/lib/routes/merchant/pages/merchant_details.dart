import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// 企业详情
class MerchantDetails extends StatefulWidget {
  ///
  const MerchantDetails({Key? key}) : super(key: key);

  @override
  _MerchantDetailsState createState() => _MerchantDetailsState();
}

class _MerchantDetailsState extends State<MerchantDetails> {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

/// 企业详情的工具类，跨组件的变量都搁这儿
class MerchantDetailsHelper {
  /// 是否收藏
  final isFavorites = false.obs;

  /// 滚动控制器
  final ScrollController scrollController = ScrollController();

  /// tabBar索引 房地产有TabBar
  final tabIndex = 0.obs;

  /// 资讯列表标题头的key
  final GlobalKey newsKey = GlobalKey();

  /// 获取资讯列表高度Y
  Map<String, double> getNewsY() {
    final temp = newsKey.currentContext!.findRenderObject() as RenderBox;

    double y = temp.localToGlobal(Offset.zero).dy;

    return {"y": y, "height": temp.size.height};
  }
}
