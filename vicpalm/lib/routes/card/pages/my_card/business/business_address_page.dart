import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

@GetXRouteGetPage(name: CardPageKeys.colleagueAddress)

/// 企业同事/旗下精英
class BusinessColleagueAddressPage extends StatefulWidget {
  ///
  const BusinessColleagueAddressPage({Key? key}) : super(key: key);

  @override
  _BusinessColleagueAddressPageState createState() =>
      _BusinessColleagueAddressPageState();
}

class _BusinessColleagueAddressPageState
    extends State<BusinessColleagueAddressPage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(titleLabel: '企业同事', body: Container());
  }
}
