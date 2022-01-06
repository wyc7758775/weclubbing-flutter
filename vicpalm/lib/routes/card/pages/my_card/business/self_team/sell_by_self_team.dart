import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/self_team_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
export 'package:com_weclubbing_vicpalm/routes/card/bindings/self_team_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

@GetXRouteGetPage(
  name: CardPageKeys.sellListByTeam,
  binding: SelfTeamBindings,
)

/// 销售列表 by mine team
class SelfElitePage extends GetView<dynamic> {
  ///
  const SelfElitePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: '销售列表',
      body: Container(),
    );
  }
}
