import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/bindings/customer_data_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/controller/customer_data_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_agent_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/models/customer_data_customer_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/widgets/agent_item_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/widgets/customer_item_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/customer_data/bindings/customer_data_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/customer_data/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 类型
enum CustomerDataMemberManagerListPageType {
  /// 合伙人
  clerk,

  /// 代理商
  agent,

  /// 客户
  customer,
}

/// 人员管理列表页面参数
class CustomerDataMemberManagerListPageProps {
  /// 构造
  const CustomerDataMemberManagerListPageProps({
    required this.type,
  });

  /// 类型
  final CustomerDataMemberManagerListPageType type;

  /// 标题
  String get title {
    switch (type) {
      case CustomerDataMemberManagerListPageType.clerk:
        return '合伙人';
      case CustomerDataMemberManagerListPageType.agent:
        return '代理商';
      case CustomerDataMemberManagerListPageType.customer:
        return '客户';
    }
  }
}

/// 人员管理列表页面
@GetXRouteGetPage(
  name: CustomerDataPageKeys.customerDataMemberManagerList,
  binding: CustomerDataBinding,
  middlewares: [
    MustSignIn,
  ],
)
class CustomerDataMemberManagerListPage
    extends GetView<CustomerDataController> {
  /// 构造
  const CustomerDataMemberManagerListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final _props = Get.arguments as CustomerDataMemberManagerListPageProps;
    late Widget _list;
    switch (_props.type) {
      case CustomerDataMemberManagerListPageType.clerk:
      case CustomerDataMemberManagerListPageType.customer:
        _list = DSList<CustomerDataCustomerListItem>.list(
          requestNetworkData: (index) =>
              controller.getClerkOrCustomerList(index, _props.type),
          itemBuilder: (item, index) => Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: CustomerItemWidget(item: item),
          ),
        );
        break;
      case CustomerDataMemberManagerListPageType.agent:
        _list = DSList<CustomerDataAgentListItem>.list(
          requestNetworkData: controller.getAgentList,
          itemBuilder: (item, index) => Padding(
            padding: const EdgeInsets.only(bottom: 12.0),
            child: AgentItemWidget(item: item),
          ),
        );
        break;
    }
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: context.color_bg,
      appBar: DSNavBar(titleText: _props.title),
      body: _list,
    );
  }
}
