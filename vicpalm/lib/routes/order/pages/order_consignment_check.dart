import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_consignment_check_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/button/button.dart';

export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';

/// 发货 - 核销 的路由参数限制
class OrderConsignmentProps {
  ///
  OrderConsignmentProps({required this.key, required this.orderInfo});

  /// 发货还是核销
  final OrderConsignmentPageType key;

  ///
  final OrderInfoEntity orderInfo;
}

@GetXRouteGetPage(
    name: OrderPageKeys.orderConsignment, binding: OrderListBinding)

/// 订单 - 发货
class OrderConsignment extends StatefulWidget {
  ///
  const OrderConsignment({Key? key}) : super(key: key);

  @override
  _OrderConsignmentState createState() => _OrderConsignmentState();
}

class _OrderConsignmentState extends State<OrderConsignment> {
  ///
  final _orderConsignmentCheckController = Get.put(OrderConsignmentCheck());

  @override
  Widget build(BuildContext context) {
    return _getContainer();
  }

  Widget _getContainer() {
    return PageWidget(
        titleLabel: _orderConsignmentCheckController.title,
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title(),
            _inputBuild(),
            SizedBox(
              height: DSCommonStyles.spcingLg,
            ),
            _confirmButton()
          ],
        ));
  }

  Widget _title() {
    return Container(
        padding: EdgeInsets.all(DSCommonStyles.spcingLg),
        child: Text(
          _orderConsignmentCheckController.labelTitle,
          style: TextStyle(
              color: Colors.black,
              fontWeight: CustomTheme.fontWeightBold,
              fontSize: DSCommonStyles.fontSizeTabs),
        ));
  }

  Widget _inputBuild() {
    TextInputType keyboardType;
    if (Get.arguments['key'] == OrderConsignmentPageType.checkQr) {
      keyboardType = TextInputType.number;
    } else {
      keyboardType = TextInputType.text;
    }
    return Container(
      padding: EdgeInsets.all(DSCommonStyles.spcingLg),
      child: TextField(
        keyboardType: keyboardType,
        maxLines: 3,
        minLines: 1,
        onChanged: (String text) {
          _orderConsignmentCheckController.inputNumber = text;
        },
      ),
    );
  }

  Widget _confirmButton() {
    return Container(
      padding: EdgeInsets.all(DSCommonStyles.spacingXs),
      child: DSButton(
        size: DSButtonSize.large,
        text: _orderConsignmentCheckController.buttonText,
        mainAxisSize: MainAxisSize.max,
        type: DSButtonType.primary,
        onPress: () {
          _orderConsignmentCheckController.handleActive();
        },
      ),
    );
  }
}
