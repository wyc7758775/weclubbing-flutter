import 'package:com_weclubbing_vicpalm/widgets/animated_card/index.dart';
import 'package:flutter/cupertino.dart';

///
const int ANIN_DURATION = 1000;

///
class AnimateHelper {
  ///
  AnimateHelper({
    required this.controller,
  });

  ///
  final InfiniteCardController controller;

  /// 切换的卡片数组
  List<Widget> _cardList = [];

  ///
  late TickerProvider _tickerProvider;

  ///
  late AnimationController _animationController;

  ///
  late Animation<double> _animation;

  /// init data
  void init(TickerProvider tickerProvider, BuildContext context) {
    _tickerProvider = tickerProvider;
    _initAnimation();
    _initCards();
  }

  /// init card widget
  void _initCards() {
    for (int i = 0; i < controller.itemCount; i++) {
      _cardList.add(
        defaultCommonTransform(
          controller.itemBuilder()[i],
          _animation.value,
          _animation.value,
          343,
          80,
          0.5 * (i + 1),
          2,
          i + 1,
        ),
      );
    }
  }

  void _initAnimation() {
    _animationController = AnimationController(
      vsync: _tickerProvider,
      duration: const Duration(
        milliseconds: ANIN_DURATION,
      ),
    );
    _animation = Tween(
      begin: 0.0,
      end: 1.0,
    ).animate(
      _animationController,
    );
  }

  ///
  List<Widget> getCardList(double width, double height) {
    return _cardList;
  }
}
