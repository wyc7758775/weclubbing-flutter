import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/widgets/animated_digit/abunated_digit.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_notifier.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import 'animated_switch_widget.dart';

///  名片详情 - 统计数据动画
class BusinessCardStatistics extends StatefulWidget {
  ///
  const BusinessCardStatistics({Key? key}) : super(key: key);

  @override
  State<BusinessCardStatistics> createState() => _BusinessCardStatisticsState();
}

class _BusinessCardStatisticsState extends State<BusinessCardStatistics>
    with TickerProviderStateMixin {
  late AnimatedSwitchController oneAnimationSwitchController =
      AnimatedSwitchController();
  late AnimatedSwitchController secondAnimationSwitchController =
      AnimatedSwitchController();

  @override
  void initState() {
    super.initState();
  }

  void startAnimation() async {
    if (oneAnimationSwitchController.startAnimation != null &&
        secondAnimationSwitchController.startAnimation != null) {
      oneAnimationSwitchController.startAnimation!();
      await Future<dynamic>.delayed(const Duration(seconds: 5));
      secondAnimationSwitchController.startAnimation!();
    }
  }

  @override
  void didUpdateWidget(BusinessCardStatistics oldWidget) {
    super.didUpdateWidget(oldWidget);
    // todo: 要死啊，放在这里来直接调
    startAnimation();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            AnimatedSwitchWidget(
              controller: oneAnimationSwitchController,
            ),
            AnimatedSwitchWidget(
              controller: secondAnimationSwitchController,
              titles: const ['总销售额', '总销售单量'],
            ),
          ],
        ),
        SizedBox(
          height: context.wbSize.s12,
        ),
      ],
    );
  }
}
