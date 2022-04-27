import 'package:com_weclubbing_vicpalm/routes/card/bindings/deily_poster_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_daliy_poster_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/daily_poster_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/card/bindings/deily_poster_bindings.dart';

@GetXRouteGetPage(
  name: CardPageKeys.dailyPoster,
  binding: DeliyPosterBindings,
)

/// 每日海报
class BusinessDailyPosterPage extends StatefulWidget {
  ///
  const BusinessDailyPosterPage({Key? key}) : super(key: key);

  @override
  _BusinessDailyPosterPageState createState() =>
      _BusinessDailyPosterPageState();
}

class _BusinessDailyPosterPageState extends State<BusinessDailyPosterPage> {
  ///
  final _dailyPosterController = Get.put(BusinessDaliyPosterController());

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '每日海报',
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: context.wbSize.s12),
        child: DSList<DailyPosterListEntity>.waterfallFlow(
          padding: EdgeInsets.only(
            top: context.wbSize.s12,
          ),
          waterfallFlowCrossAxisCount: 2,
          waterfallFlowMainAxisSpacing: context.wbSize.s12,
          waterfallFlowCrossAxisSpacing: context.wbSize.s12,
          requestNetworkData: (int index) async =>
              _dailyPosterController.getDailyPosterApi(
            index,
          ),
          itemBuilder: _itemBuilder,
          frameRendering: true,
          frameRenderingPlaceholderBuilder: _placeholderBuilder,
        ),
      ),
    );
  }

  Widget _placeholderBuilder(DailyPosterListEntity item, int index) {
    return const SizedBox();
  }

  Widget _itemBuilder(DailyPosterListEntity item, int index) {
    return DSTouchable(
      onPress: () {
        _dailyPosterController.navDetail(item);
      },
      child: Stack(
        children: [
          DSImage.network(
            item.example ?? '',
            height: 220,
            width: 170,
            fit: BoxFit.fitWidth,
            alignment: Alignment.topCenter,
            borderRadius: BorderRadius.circular(12),
            shape: BoxShape.rectangle,
          ),
          Positioned(
            bottom: 0,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: Get.context!.wbSize.s8),
              width: 170,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(context.wbSize.radius12),
                ),
                color: Get.context!.color_27292b.withOpacity(0.5),
              ),
              child: Row(
                children: [
                  SizedBox(
                    width: Get.context!.wbSize.s12,
                  ),
                  Text(
                    item.date ?? '',
                    style: Get.context!.t15.color_white(context),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
