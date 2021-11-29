import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/models/fee_pay_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/widges/check_right_left_bg.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

///资费选择
class ServicesSelected extends StatefulWidget {
  ///
  const ServicesSelected({
    Key? key,
    required this.services,
    required this.callback,
    required this.merchantType,
  }) : super(key: key);

  ///服务
  final List<FeePayInfoServices> services;

  ///回调函数
  final Function callback;

  ///企业类型
  final String merchantType;
  @override
  _ServicesSelected createState() => _ServicesSelected();
}

class _ServicesSelected extends State<ServicesSelected> {
  final services = <bool>[].obs;
  @override
  Widget build(BuildContext context) {
    services.clear();
    final widgetArray = <Widget>[];
    for (var i = 0; i < widget.services.length; i++) {
      final item = widget.services[i];
      if (item.choose != null && item.choose == true) {
        services.add(true);
      } else {
        services.add(false);
      }

      final name = item.name ?? "";
      final fee = item.fee ?? "0";
      final text = item.name ?? "";
      final check = item.choose ?? false;
      widgetArray.add(CheckRightLeftBg(
        rightText: name,
        rightStyle: context.t12.normal,
        leftText: Util.getPriceInFen2yuan(fee) + text,
        leftStyle: context.t11.light,
        check: check,
        checkCallback: (bool value) {
          services[i] = value;
        },
      ));
    }

    return Container(
      padding: const EdgeInsets.all(16),
      height: 500,
      decoration: BoxDecoration(
          color: context.color_ffffff,
          borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(16.0), topRight: Radius.circular(16.0))),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(child: SizedBox()),
              SizedBox(
                child: Text(
                  "增值服务项",
                  style: context.t16.normal,
                ),
              ),
              Expanded(
                  child: Row(
                children: [
                  const Expanded(child: SizedBox()),
                  Text("查看详情", style: context.t12.light),
                  DSTouchable(
                      onPress: () {},
                      child: Row(
                        children: [
                          const SizedBox(width: 6),
                          Icon(Icons.keyboard_arrow_right,
                              color: context.color_858c96, size: 20),
                        ],
                      )),
                ],
              )),
            ],
          ),
          const SizedBox(height: 12),
          Column(
            children: widgetArray,
          ),
          const Expanded(child: SizedBox()),
          getButtonImage(),
        ],
      ),
    );
  }

  ///按钮图片
  Widget getButtonImage() {
    String type = "merchant";
    if (widget.merchantType != "") {
      type = widget.merchantType;
    }
    return Container(
        padding: const EdgeInsets.only(bottom: 16, top: 16),
        child: Row(
          children: [
            if (type != "")
              DSTouchable(
                onPress: () {
                  for (int i = 0; i < widget.services.length; i++) {
                    widget.services[i].choose = services[i];
                  }
                  widget.callback(widget.services);
                  Navigator.pop(context);
                },
                child: DSImage.network(
                    "https://oss.vicpalm.com/static/weclubbing/checkin/img/" +
                        type +
                        "/confirm.png",
                    width: 343,
                    height: 44),
              )
          ],
        ));
  }
}
