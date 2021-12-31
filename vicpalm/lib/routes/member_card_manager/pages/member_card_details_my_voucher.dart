import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/bindings/my_ticket_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/controller/member_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/widgets/ticket_item.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/list/list.dart';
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

  ///  控制器
  final controller = Get.find<MemberCardDetailsController>();

  ///  控制器
  final listController = DSListController<CouponList>();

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
        action: [
          if (tabController.index != 0)
            DSTouchable(
              onPress: _delete,
              child: DSImage.asset(
                "assets/images/membercard/icon_delete@3x.png",
                height: 20,
                width: 20,
              ),
            )
        ],
        body: Column(
          children: [
            //  tab
            tab(),
            //  list
            view(),
          ],
        ));
  }

  ///  tab
  Widget tab() {
    return Container(
      height: 44,
      width: MediaQuery.of(context).size.width,
      color: DSColors.white,
      child: DSTabBar(
        controller: tabController,
        onTap: (int index) {
          listController.refresh();
          setState(() {});
        },
        tabs: [
          Text("可用券", style: context.t16.color_black(context)),
          Text("已使用", style: context.t16.color_black(context)),
          Text("失效券", style: context.t16.color_black(context)),
        ],
      ),
    );
  }

  ///  list
  Widget view() {
    return Expanded(
        child: DSList<CouponList>.list(
            listController: listController,
            requestNetworkData: (int index) async {
              final result =
                  await controller.getCanUse(index, tabController.index);
              return DSListRequestNetworkResult<CouponList>(
                data: result.xList ?? [],
                noMore: (result.xList ?? []).length < 20,
              );
            },
            itemBuilder: (CouponList item, int index) {
              return TicketItem(
                item: item,
                onPress: () {
                  Get.toNamed<dynamic>(CompanyPageKeys.companyDetailsPage,
                      arguments: controller.memberCardDetails.storeCode);
                },
              );
            }));
  }

  ///  删除券
  void _delete() {
    DSDialog.show(
        titleText: "全部删除",
        titleTextStyle: context.t16.color_black(context),
        contentWidget: Center(
          child: Text(
            "是否全部删除已使用/已失效记录",
            style: context.t14.color_black(context),
          ),
        ),
        confirmText: "确认删除",
        confirmTextStyle: context.t14.color_ff3b30(context),
        onConfirm: () async {
          bool tag = await controller.delete(tabController.index);
          if (tag) {
            listController.refresh();
          }
        });
  }
}
