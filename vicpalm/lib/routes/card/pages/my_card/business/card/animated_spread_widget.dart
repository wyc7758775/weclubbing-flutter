import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/animated_digit/abunated_digit.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

///
class AnimatedSpreadWidget extends StatefulWidget {
  ///
  const AnimatedSpreadWidget({Key? key, required this.child}) : super(key: key);

  ///
  final Widget child;

  @override
  _AnimatedSpreadWidgetState createState() => _AnimatedSpreadWidgetState();
}

class _AnimatedSpreadWidgetState extends State<AnimatedSpreadWidget>
    with SingleTickerProviderStateMixin {
  /// 商务名片 控制器
  final _businessCardController = Get.find<BusinessCardController>();

  late AnimationController _ctrlAnimationPopMenu;

  @override
  void initState() {
    super.initState();
    initAnimation();
  }

  void initAnimation() {
    _ctrlAnimationPopMenu = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 250));
  }

  Future<void> startAnimation() async {}

  Future<void> resetStatus() async {}

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        return _businessCardController.isShowMerchantList
            ? Container(
                child: widget.child,
              )
            : Container();
      },
    );
  }

  @override
  void dispose() {
    super.dispose();
    _ctrlAnimationPopMenu.dispose();
  }
}
