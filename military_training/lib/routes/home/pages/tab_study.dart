import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:military_training/widgets/page_widget.dart';

/// 消息
class TabStudy extends StatefulWidget {
  ///
  const TabStudy({Key? key}) : super(key: key);

  @override
  _TabStudyState createState() => _TabStudyState();
}

class _TabStudyState extends State<TabStudy> with KeepAliveParentDataMixin {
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
