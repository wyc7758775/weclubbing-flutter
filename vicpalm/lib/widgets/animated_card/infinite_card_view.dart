import 'package:com_weclubbing_vicpalm/widgets/animated_card/animate_helper.dart';
import 'package:com_weclubbing_vicpalm/widgets/animated_card/index.dart';
import 'package:flutter/material.dart';

/// 单个卡片动画
class InfiniteCards extends StatefulWidget {
  ///
  const InfiniteCards({
    Key? key,
    required this.controller,
    required this.width,
    required this.height,
  }) : super(key: key);

  ///
  final double width;

  ///
  final double height;

  ///
  final InfiniteCardController controller;

  @override
  _InfiniteCardsState createState() => _InfiniteCardsState();
}

class _InfiniteCardsState extends State<InfiniteCards>
    with TickerProviderStateMixin {
  ///
  late AnimateHelper _helper;

  @override
  void initState() {
    super.initState();
    _helper = AnimateHelper(
      controller: widget.controller,
    );
    _helper.init(this, context);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        children: _helper.getCardList(
          widget.width,
          widget.height,
        ),
      ),
    );
  }
}
