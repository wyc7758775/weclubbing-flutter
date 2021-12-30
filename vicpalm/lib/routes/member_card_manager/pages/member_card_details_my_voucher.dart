import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/my_ticket_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/tabs/tabs.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/my_ticket_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

@GetXRouteGetPage(
    name: MemberCardManagerKeys.myTicket, binding: MyTicketBindings)

///  会员卡-我的券
class MemberCardDetailsMyVoucher extends StatefulWidget {
  ///  构造
  const MemberCardDetailsMyVoucher({Key? key}) : super(key: key);

  @override
  _MemberCardDetailsMyVoucherState createState() =>
      _MemberCardDetailsMyVoucherState();
}

class _MemberCardDetailsMyVoucherState extends State<MemberCardDetailsMyVoucher>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  /// 初始化调用
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "我的券",
        // titleStyle: context.,
        body: Column(
          children: [
            //  tab
            tab(),
            //  list
            view(),
          ],
        ));
  }

  ///  view
  Widget view() {
    return Expanded(
        child: DSTabBarView(
      controller: tabController,
      children: [
        Text("可用券", style: context.t16.color_black(context)),
        Text("已使用", style: context.t16.color_black(context)),
        Text("失效券", style: context.t16.color_black(context)),
      ],
    ));
  }

  ///  tab
  Widget tab() {
    return Container(
      height: 50,
      width: MediaQuery.of(context).size.width,
      color: DSColors.white,
      child: DSTabBar(
        controller: tabController,
        tabs: [
          Text("可用券", style: context.t16.color_black(context)),
          Text("已使用", style: context.t16.color_black(context)),
          Text("失效券", style: context.t16.color_black(context)),
        ],
      ),
    );
  }
}
