import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/card_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/card_details_controller.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

/// create by 韦斌 on 2021/7/21 14:29
/// 说明: 名片详情界面
@GetXRouteGetPage(name: CardPageKeys.cardDetails, binding: CardDetailsBinding)
class CardDetailsPage extends GetView<CardDetailsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EasyRefresh(
        onRefresh: () async {},
        child: CustomScrollView(
          slivers: [
            ExtendedSliverAppbar(
              toolBarColor: Colors.white,
              isOpacityFadeWithTitle: false,
              // isOpacityFadeWithToolbar: false,
              title: const Text(
                '数据统计',
                style: TextStyle(color: Colors.black),
              ),
              leading: const BackButton(
                color: Colors.black,
              ),
              background: Container(
                width: MediaQuery.of(context).size.width,
                height: 200,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF2E6DFF),
                      Color(0xFF5ABDFF),
                    ],
                  ),
                ),
              ),
              actions: const Padding(
                padding: EdgeInsets.all(10.0),
                child: Icon(
                  Icons.menu,
                  color: Colors.black,
                ),
              ),
              // onBuild: () {},
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate((content, index) {
                return Container(
                  height: 85,
                  alignment: Alignment.center,
                  color: Colors.primaries[index % Colors.primaries.length],
                  child: Text(
                    '$index',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                );
              }, childCount: 25),
            )
          ],
        ),
      ),
    );
  }
}
