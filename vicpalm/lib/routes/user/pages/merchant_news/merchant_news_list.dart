import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/merchant_news_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/merchant_news_controller.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// 企业展示
@GetXRouteGetPage(
    name: UserPageKeys.merchantNewsList, binding: MerchantNewsBinding)
class MerchantNewsList extends StatefulWidget {
  ///
  const MerchantNewsList({Key? key}) : super(key: key);

  @override
  _MerchantNewsListState createState() => _MerchantNewsListState();
}

class _MerchantNewsListState extends State<MerchantNewsList> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(body: Container());
  }
}
