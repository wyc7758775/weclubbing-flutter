import 'package:com_weclubbing_vicpalm/routes/card/bindings/deily_poster_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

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
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '2021-10-21',
      body: Container(),
    );
  }
}
