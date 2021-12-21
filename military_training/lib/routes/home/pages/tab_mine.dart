import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:military_training/widgets/page_widget.dart';

/// 我的
class TabMine extends StatefulWidget {
  ///
  const TabMine({Key? key}) : super(key: key);

  @override
  _TabMineState createState() => _TabMineState();
}

class _TabMineState extends State<TabMine> with KeepAliveParentDataMixin {
  @override
  bool get keptAlive => true;

  @override
  Widget build(BuildContext context) {
    return PageWidget(showAppBar: false, body: getContent());
  }

  Widget getContent() {
    return Container();
  }

  @override
  void detach() {}
}
