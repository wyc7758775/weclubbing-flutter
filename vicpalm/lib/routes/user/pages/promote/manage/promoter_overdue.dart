import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/promoter_overdue_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promoter_overdue_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_expire_mine_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/merchant_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/promoter_overdue_item.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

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
  /// 控制器
  final _promoterOverdueController = Get.find<PromoterOverdueController>();

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "过期企业管理",
      body: SafeArea(
        child: DSList<GetExpireMineResponseDataList>.list(
          requestNetworkData: _promoterOverdueController.getExpireMines,
          itemBuilder: (GetExpireMineResponseDataList item, int index) {
            // return PromoterOverdueItem(item: item);
            return MerchantItemPage(
              name: item.name,
              tagName: item.tagName,
              // free: item.free,
              checkInST: item.checkInST,
              checkInET: item.checkInET,
              onPress: () {
                Get.toNamed<dynamic>(
                  CompanyPageKeys.companyDetailsPage,
                  arguments: item.code,
                );
              },
            );
          },
        ),
      ),
    );
  }
}
