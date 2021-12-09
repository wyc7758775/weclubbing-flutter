import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/widgets/animated_digit/abunated_digit.dart';
import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_notifier.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 模块切换控制器
class AnimatedSwitchController {
  ///
  Function? startAnimation;

  ///
  Function? resetAnimation;
}

///
class AnimatedSwitchWidget extends StatefulWidget {
  ///
  const AnimatedSwitchWidget({Key? key, this.controller, this.titles})
      : super(key: key);

  ///
  final AnimatedSwitchController? controller;

  ///
  final List<String>? titles;

  @override
  _AnimatedSwitchWidgetState createState() => _AnimatedSwitchWidgetState();
}

class _AnimatedSwitchWidgetState extends State<AnimatedSwitchWidget>
    with TickerProviderStateMixin {
  ///
  final AnimatedDigitController _digitController = AnimatedDigitController(0);

  late AnimationController _firstController;
  late AnimationController _positionController;

  late AnimationController _numberController;

  /// 方块大小
  late Animation<double> _scaleAnimation;

  late Animation<double> _alphaAnimation;

  late Animation<Offset> _curveAnimation;

  late Animation<Offset> _mTopAnimation;

  late Animation<double> _mAlphaAnimation;

  ///
  final _steps = 0.obs;

  ///
  int get steps => _steps.value;

  ///
  set steps(int value) {
    _steps(value);
  }

  @override
  void initState() {
    /// 第二段动画控制器
    _positionController = AnimationController(
        duration: const Duration(milliseconds: 300), vsync: this);

    /// 数字动画控制器
    _numberController = AnimationController(
        duration: const Duration(milliseconds: 1000), vsync: this)
      ..addStatusListener((status) {});

    /// 第一段动画控制器
    _firstController = AnimationController(
        duration: const Duration(milliseconds: 500), vsync: this)
      ..addStatusListener((status) async {
        if (status == AnimationStatus.completed) {
          _digitController.addValue(1314);
          await Future<dynamic>.delayed(const Duration(seconds: 3));
          _steps(1);
          _positionController.forward();
          await Future<dynamic>.delayed(const Duration(seconds: 3));
          _steps(0);
          _firstController.reset();
          _positionController.reset();
          _numberController.reset();
          _digitController.resetValue(0);
        } else if (status == AnimationStatus.dismissed) {
          await Future<dynamic>.delayed(const Duration(milliseconds: 2000));
          _firstController.forward();
        }
      });

    /// 第一段动画
    _scaleAnimation = Tween<double>(begin: 0.95, end: 1)
        .chain(CurveTween(curve: Curves.easeIn))
        .animate(_firstController);
    _alphaAnimation = Tween<double>(begin: 0, end: 1)
        .chain(CurveTween(curve: Curves.easeIn))
        .animate(_firstController);
    _curveAnimation =
        Tween(begin: const Offset(0.1, 0.1), end: const Offset(0, 0))
            .chain(CurveTween(curve: Curves.easeIn))
            .animate(_firstController);

    /// 第二段动画
    _mTopAnimation =
        Tween(begin: const Offset(0, 0), end: const Offset(0, -0.2))
            .chain(CurveTween(curve: Curves.easeIn))
            .animate(_positionController);
    _mAlphaAnimation = Tween<double>(begin: 1, end: 0)
        .chain(CurveTween(curve: Curves.easeIn))
        .animate(_positionController);

    if (widget.controller != null) {
      widget.controller!.startAnimation = startAnimation;
      widget.controller!.resetAnimation = resetStatus;
    }
    super.initState();
  }

  Future<void> startAnimation() async {
    _firstController.forward();
  }

  Future<void> resetStatus() async {
    _steps(0);
    _firstController.reset();
    _positionController.reset();
    _numberController.reset();
    _digitController.resetValue(0);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Obx(
        () => Row(
          children: [
            SizedBox(
              width: context.wbSize.s12,
            ),
            Expanded(
              child: SlideTransition(
                position: _steps.value == 0 ? _curveAnimation : _mTopAnimation,
                child: FadeTransition(
                  opacity:
                      _steps.value == 0 ? _alphaAnimation : _mAlphaAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      height: 80,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(
                            Radius.circular(context.wbSize.radius12)),
                        color: context.color_white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSImage.asset(
                              'assets/images/user/user_tab_page/icon_position.png',
                              width: context.wbSize.iconSize24,
                              height: context.wbSize.iconSize24),
                          SizedBox(
                            width: context.wbSize.s12,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AnimatedDigitWidget(
                                controller: _digitController,
                                textStyle:
                                    context.t16.color_27292b(context).fw500,
                                fractionDigits: 2,
                                enableDigitSplit: true,
                              ),
                              SizedBox(
                                height: context.wbSize.s8,
                              ),
                              Text(
                                widget.titles?[0] ?? '公司旗下精英',
                                style: context.t11.color_858c96(context),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: context.wbSize.s12,
            ),
            Expanded(
              child: SlideTransition(
                position: _steps.value == 0 ? _curveAnimation : _mTopAnimation,
                child: FadeTransition(
                  opacity:
                      _steps.value == 0 ? _alphaAnimation : _mAlphaAnimation,
                  child: ScaleTransition(
                    scale: _scaleAnimation,
                    child: Container(
                      height: 80,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(
                            Radius.circular(context.wbSize.radius12)),
                        color: context.color_white,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSImage.asset(
                              'assets/images/user/user_tab_page/icon_position.png',
                              width: context.wbSize.iconSize24,
                              height: context.wbSize.iconSize24),
                          SizedBox(
                            width: context.wbSize.s12,
                          ),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AnimatedDigitWidget(
                                controller: _digitController,
                                textStyle:
                                    context.t16.color_27292b(context).fw500,
                                fractionDigits: 2,
                                enableDigitSplit: true,
                              ),
                              SizedBox(
                                height: context.wbSize.s8,
                              ),
                              Text(
                                widget.titles?[1] ?? '已服务客户',
                                style: context.t11.color_858c96(context),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              width: context.wbSize.s12,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _firstController.dispose();
    _digitController.dispose();
    _numberController.dispose();
    _positionController.dispose();
  }
}
