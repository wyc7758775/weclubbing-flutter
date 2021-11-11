import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/im/models/get_im_member_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/string_value.dart';
import 'package:com_weclubbing_vicpalm/routes/order/controllers/order_consignment_check_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/button/button.dart';
import 'package:weclubbing_design/widgets/field/field.dart';

export 'package:com_weclubbing_vicpalm/routes/order/bindings/order_list_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';

@GetXRouteGetPage(
    name: OrderPageKeys.orderConsignment, binding: OrderListBinding)

/// 订单 - 发货
class OrderConsignment extends StatefulWidget {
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
    return Container(
      padding: EdgeInsets.all(DSCommonStyles.spcingLg),
      child: TextField(
        maxLines: 3,
        minLines: 1,
        // decoration: InputDecoration(
        //     // isDense: true,
        //     border: InputBorder.none,
        //     hintText: OrderString.victualCode,
        //     co
        //     hintStyle: TextStyle(
        //         color: DSColors.color_CC, fontSize: CustomTheme.fontSize14),
        //     contentPadding: EdgeInsets.zero),
        onChanged: (String text) {
          print('获取当前输入的内容：$text');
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
        onPress: () {},
      ),
    );
  }
}
