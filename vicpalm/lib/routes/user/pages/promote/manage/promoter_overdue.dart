import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/promoter_overdue_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/user/bindings/promoter_overdue_binding.dart';

/// create by 韦斌 on 2021/9/6 14:48
/// 说明: 过期企业管理
@GetXRouteGetPage(
  name: UserPageKeys.promoterOverduePage,
  binding: PromoterOverdueBinding,
)
class PromoterOverduePage extends StatefulWidget {
  /// 构造函数
  const PromoterOverduePage({Key? key}) : super(key: key);

  @override
  _PromoterOverduePageState createState() => _PromoterOverduePageState();
}

class _PromoterOverduePageState extends State<PromoterOverduePage> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "过期企业管理",
      body: Container(
        width: 100,
        height: 100,
        color: Colors.red,
      ),
    );
  }
}
