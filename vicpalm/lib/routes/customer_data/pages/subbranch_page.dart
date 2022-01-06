import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/bindings/customer_data_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/controller/customer_data_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/customer_data/bindings/customer_data_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/customer_data/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/sign/middlewares/must_sign_in.dart';

/// 商家雷达页面
@GetXRouteGetPage(
  name: CustomerDataPageKeys.customerDataSubbranch,
  binding: CustomerDataBinding,
  middlewares: [
    MustSignIn,
  ],
)
class CustomerDataMerchantRadarPage extends GetView<CustomerDataController> {
  /// 构造
  const CustomerDataMerchantRadarPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
