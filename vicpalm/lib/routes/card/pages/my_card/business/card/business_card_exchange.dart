import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 交换名片弹窗
class BusinessCardExchange extends StatefulWidget {
  ///
  const BusinessCardExchange({Key? key}) : super(key: key);

  @override
  _BusinessCardExchangeState createState() => _BusinessCardExchangeState();
}

class _BusinessCardExchangeState extends State<BusinessCardExchange> {
  ///  商务名片控制器
  final _businessCardController = Get.find<BusinessCardController>();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: 350,
          color: context.color_f8f8f8,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(
              vertical: context.wbSize.s8,
            ),
            itemBuilder: _buildItem,
            itemCount: 10,
            separatorBuilder: (BuildContext context, int index) {
              return SizedBox(
                height: context.wbSize.s8,
              );
            },
          ),
        ),
        _buildNewAdd(),
      ],
    );
  }

  Widget _buildNewAdd() {
    return DSTouchable(
      child: Container(
        margin: EdgeInsets.all(context.wbSize.s8),
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(context.wbSize.radius12),
          color: context.color_white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DSIcon(
              icon: Icons.add,
              color: context.color_primary,
              size: context.wbSize.iconSize24,
            ),
            SizedBox(
              height: context.wbSize.s4,
            ),
            Text(
              'exchange_add_label'.tr,
              style: context.t12.fw400.color_858c96(context),
            ),
          ],
        ),
      ),
    );
  }

  /// iterm
  Widget _buildItem(BuildContext context, int index) {
    return DSTouchable(
      onPress: () {
        _businessCardController.handleExchangeItem(index);
      },
      child: Obx(
        () => Container(
          margin: EdgeInsets.symmetric(horizontal: context.wbSize.s8),
          padding: EdgeInsets.all(context.wbSize.s8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(context.wbSize.radius12),
            color: _businessCardController.currentExchangeItem == index
                ? context.color_primary_14
                : context.color_white,
          ),
          child: Row(
            children: [
              _buildProfile(context),
              SizedBox(
                width: context.wbSize.s8,
              ),
              _buildItemInfo(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfile(BuildContext context) {
    return Container(
      width: 46,
      height: 46,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(context.wbSize.radius12),
        color: Colors.red,
      ),
    );
  }

  Widget _buildItemInfo(BuildContext context) {
    final labelFont = context.t12.fw400.color_858c96(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'wx可乐加冰',
          style: context.t16.fw400.color_27292b(context),
        ),
        SizedBox(
          height: context.wbSize.s4,
        ),
        Row(
          children: [
            Text(
              '事业合伙人',
              style: labelFont,
            ),
            SizedBox(
              width: context.wbSize.s8,
            ),
            Text(
              '18176102422',
              style: labelFont,
            ),
          ],
        ),
        SizedBox(
          height: context.wbSize.s4,
        ),
        Text(
          '冰淇淋',
          style: labelFont,
        ),
      ],
    );
  }
}
