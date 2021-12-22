import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:military_training/widgets/page_widget.dart';

/// 消息
class TabMsg extends StatefulWidget {
  ///
  const TabMsg({Key? key}) : super(key: key);

  @override
  _TabMsgState createState() => _TabMsgState();
}

class _TabMsgState extends State<TabMsg> with KeepAliveParentDataMixin {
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
