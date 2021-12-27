import 'package:com_weclubbing_vicpalm/routes/card/bindings/deily_poster_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_daliy_poster_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/card/bindings/deily_poster_bindings.dart';

@GetXRouteGetPage(
  name: CardPageKeys.dailyPosterDetail,
  binding: DeliyPosterBindings,
)

///
class BusinessDailyPosterDetail extends StatefulWidget {
  ///
  const BusinessDailyPosterDetail({Key? key}) : super(key: key);

  @override
  _BusinessDailyPosterDetailState createState() =>
      _BusinessDailyPosterDetailState();
}

class _BusinessDailyPosterDetailState extends State<BusinessDailyPosterDetail> {
  ///
  final _dailyPosterController = Get.find<BusinessDaliyPosterController>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: _dailyPosterController.currentPoster.date,
      action: [
        DSIcon(
          onPress: _dailyPosterController.shareDetailPost,
          icon: Icons.ios_share,
          size: context.wbSize.iconSize24,
        )
      ],
      body: DSLoader(
        request: _dailyPosterController.getPosterUrl,
        builder: (BuildContext context) {
          return SingleChildScrollView(
            child: DSTouchable(
              onLongPress: _dailyPosterController.shareDetailPost,
              child: DSImage.network(
                _dailyPosterController.posterUrl,
              ),
            ),
          );
        },
      ),
    );
  }
}
