import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/side_navigation_item_page.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/sidebar/sidebar.dart';

/// 侧边导航界面
class SideNavigationPage extends StatefulWidget {
  /// 构造函数
  const SideNavigationPage({Key? key}) : super(key: key);

  @override
  _SideNavigationPageState createState() => _SideNavigationPageState();
}

class _SideNavigationPageState extends State<SideNavigationPage> {
  final List<Widget> _listView = [];

  /// 处理分类
  Container handleClassification() {
    return Container(
      color: DSColors.color_F8,
      child: ListView.builder(
        itemCount: 10,
        itemBuilder: (BuildContext context, int index) {
          return Container(
            margin: EdgeInsets.only(
              top: index == 0 ? 0 : 12,
              left: 12,
              right: 12,
            ),
            child: const SideNavigationItemPage(),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    _listView.insert(0, handleClassification());

    List.generate(4, (index) {
      _listView.add(Text(index.toString()));
    });

    return DSSidebar(
      items: List<String>.generate(5, (i) => 'menu $i'),
      // active: 1,
      // selectedColor: Colors.black,
      // unSelectColor: Colors.grey,
      // menuHeight: 100,
      menuWidth: 84,
      content: _listView,
      change: (a) {
        print('a=$a');
      },
    );
  }
}
