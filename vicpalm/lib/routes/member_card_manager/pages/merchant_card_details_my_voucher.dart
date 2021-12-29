import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/my_ticket_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/my_ticket_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

@GetXRouteGetPage(
    name: MemberCardManagerKeys.myTicket, binding: MyTicketBindings)

///  会员卡-我的券
class MerchantCardDetailsMyVoucher extends StatefulWidget {
  ///  构造
  const MerchantCardDetailsMyVoucher({Key? key}) : super(key: key);

  @override
  _MerchantCardDetailsMyVoucherState createState() =>
      _MerchantCardDetailsMyVoucherState();
}

class _MerchantCardDetailsMyVoucherState
    extends State<MerchantCardDetailsMyVoucher> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
        titleLabel: "我的券",
        // titleStyle: context.,
        body: Container());
  }
}
