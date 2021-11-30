import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

@GetXRouteGetPage(name: CardPageKeys.dailyPoster)

/// 每日海报
class BusinessDailyPosterPage extends StatefulWidget {
  ///
  const BusinessDailyPosterPage({Key? key}) : super(key: key);

  @override
  _BusinessDailyPosterPageState createState() =>
      _BusinessDailyPosterPageState();
}

class _BusinessDailyPosterPageState extends State<BusinessDailyPosterPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: '每日海报', body: Container());
  }
}
