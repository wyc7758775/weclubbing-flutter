import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/bindings/customer_data_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/commons/utils.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/controller/customer_data_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/pages/member_manager_list_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/widgets/customer_data_line_chart_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/widgets/customer_item_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/customer_data/bindings/customer_data_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/customer_data/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 客户数据页面参数
class CustomerDataPageProps {
  /// 构造
  const CustomerDataPageProps({
    required this.merchantCode,
    required this.role,
    required this.userId,
  });

  /// 商家代码
  final String merchantCode;

  /// 用户角色
  final String role;

  /// 用户id
  final String userId;

  /// 角色类型
  CustomerDataMemberType get roleType => role.customerDataMemberTypeFromRole;

  /// 是否商家，否则合伙人
  bool get isMerchantOrClerk =>
      roleType == CustomerDataMemberType.merchantOwner;
}

/// 客户数据页面
@GetXRouteGetPage(
  name: CustomerDataPageKeys.customerData,
  binding: CustomerDataBinding,
  middlewares: [
    MustSignIn,
  ],
)
class CustomerDataPage extends GetView<CustomerDataController> {
  /// 构造
  const CustomerDataPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(
        titleText: '客户数据',
      ),
      body: DSLoader.withRefresher(
        request: controller.requestCustomerData,
        onRefresh: () => controller.requestCustomerData(forceRefresh: true),
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.only(top: 12, left: 12, right: 12),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: context.color_white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      DSGridTheme.merge(
                        data: const DSGridThemeData(
                          itemContentSpacer: 8,
                        ),
                        child: Obx(() {
                          final _statistics = controller.customerDataStatistics;
                          return DSGrid(
                            columnNum: 2,
                            children: [
                              DSGridItem(
                                iconWidget:
                                    Text('总客户量', style: context.t14.fw500),
                                textWidget: Text(
                                  '${_statistics.sumCustomercount ?? 0}人',
                                  style:
                                      context.t16.fw500.color_primary(context),
                                ),
                              ),
                              DSGridItem(
                                iconWidget:
                                    Text('近月客户量', style: context.t14.fw500),
                                textWidget: Text(
                                  '${_statistics.customercount30 ?? 0}人',
                                  style:
                                      context.t16.fw500.color_primary(context),
                                ),
                              ),
                              DSGridItem(
                                iconWidget:
                                    Text('近7天新增客户', style: context.t14.fw500),
                                textWidget: Text(
                                  '${_statistics.customercount7 ?? 0}人',
                                  style:
                                      context.t16.fw500.color_primary(context),
                                ),
                              ),
                              DSGridItem(
                                iconWidget:
                                    Text('今日新增客户', style: context.t14.fw500),
                                textWidget: Text(
                                  '${_statistics.customernumToday ?? 0}人',
                                  style:
                                      context.t16.fw500.color_primary(context),
                                ),
                              ),
                              DSGridItem(
                                iconWidget:
                                    Text('新增收益', style: context.t14.fw500),
                                textWidget: Text(
                                  '${_statistics.todayIncome ?? 0}元',
                                  style:
                                      context.t16.fw500.color_primary(context),
                                ),
                              ),
                              DSGridItem(
                                iconWidget:
                                    Text('累计访问量', style: context.t14.fw500),
                                textWidget: Text(
                                  '${_statistics.views ?? 0}人',
                                  style:
                                      context.t16.fw500.color_primary(context),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                      const CustomerDataLineChartWidget(),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Obx(() {
                  final _items = controller.customerListSlice;
                  final _itemWidgets = <Widget>[];
                  for (final item in _items) {
                    _itemWidgets.add(CustomerItemWidget(item: item));
                  }
                  if (_itemWidgets.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return Container(
                    decoration: BoxDecoration(
                      color: context.color_white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DSCell(
                          title: '客户概况',
                          value: '查看更多',
                          showArrow: true,
                          onPress: () {
                            Get.toNamed<void>(
                              CustomerDataPageKeys
                                  .customerDataMemberManagerList,
                              arguments:
                                  const CustomerDataMemberManagerListPageProps(
                                type: CustomerDataMemberManagerListPageType
                                    .customer,
                              ),
                            );
                          },
                        ),
                        ..._itemWidgets,
                      ],
                    ),
                  );
                }),
              ],
            ),
          );
        },
      ),
    );
  }
}
