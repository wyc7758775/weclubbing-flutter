import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/apply_promote_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/apply_promote_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/12/15 16:34
/// 说明: 成为推广人
@GetXRouteGetPage(
  name: UserPageKeys.applyPromote,
  binding: ApplyPromoteBinding,
)
class ApplyPromote extends StatefulWidget {
  /// 成为推广人
  const ApplyPromote({Key? key}) : super(key: key);

  @override
  _ApplyPromoteState createState() => _ApplyPromoteState();
}

class _ApplyPromoteState extends State<ApplyPromote> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "推广员申请",
      body: Container(),
    );
  }
}
