import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/bindings/customer_data_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/controller/customer_data_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/pages/member_manager_list_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/widgets/agent_item_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/widgets/customer_item_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/customer_data/bindings/customer_data_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/customer_data/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 人员管理页面
@GetXRouteGetPage(
  name: CustomerDataPageKeys.customerDataMemberManager,
  binding: CustomerDataBinding,
  middlewares: [
    MustSignIn,
  ],
)
class CustomerDataMemberManagerPage extends GetView<CustomerDataController> {
  /// 构造
  const CustomerDataMemberManagerPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.color_bg,
      appBar: const DSNavBar(
        titleText: '客户数据',
      ),
      body: DSLoader.withRefresher(
        request: controller.requestMemberManagerData,
        onRefresh: () =>
            controller.requestMemberManagerData(forceRefresh: true),
        builder: (context) {
          return Padding(
            padding: const EdgeInsets.only(top: 12, left: 12, right: 12),
            child: Column(
              children: [
                Obx(() {
                  final _items = controller.clerkListSlice;
                  final _itemWidgets = <Widget>[];
                  for (final item in _items) {
                    _itemWidgets.add(CustomerItemWidget(item: item));
                  }
                  if (_itemWidgets.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return Container(
                    margin: const EdgeInsets.only(top: 12),
                    decoration: BoxDecoration(
                      color: context.color_white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DSCell(
                          title: '合伙人概况',
                          value: '查看更多',
                          showArrow: true,
                          onPress: () {
                            Get.toNamed<void>(
                              CustomerDataPageKeys
                                  .customerDataMemberManagerList,
                              arguments:
                                  const CustomerDataMemberManagerListPageProps(
                                type:
                                    CustomerDataMemberManagerListPageType.clerk,
                              ),
                            );
                          },
                        ),
                        ..._itemWidgets,
                      ],
                    ),
                  );
                }),
                Obx(() {
                  final _items = controller.agentListSlice;
                  final _itemWidgets = <Widget>[];
                  for (final item in _items) {
                    _itemWidgets.add(AgentItemWidget(item: item));
                  }
                  if (_itemWidgets.isEmpty) {
                    return const SizedBox.shrink();
                  }
                  return Container(
                    margin: const EdgeInsets.only(top: 12),
                    decoration: BoxDecoration(
                      color: context.color_white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        DSCell(
                          title: '代理商概况',
                          value: '查看更多',
                          showArrow: true,
                          onPress: () {
                            Get.toNamed<void>(
                              CustomerDataPageKeys
                                  .customerDataMemberManagerList,
                              arguments:
                                  const CustomerDataMemberManagerListPageProps(
                                type:
                                    CustomerDataMemberManagerListPageType.agent,
                              ),
                            );
                          },
                        ),
                        ..._itemWidgets,
                      ],
                    ),
                  );
                }),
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
                    margin: const EdgeInsets.only(top: 12),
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
