import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/address_book/address_book_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/address_book/side_navigation_item_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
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

  final _addressBookController = Get.put(AddressBookController());

  int tabIndex = 0;

  @override
  void initState() {
    super.initState();
    _loadData(isRefresh: true);
  }

  Future<bool> _refresh() async {
    await _loadData(isRefresh: true);
    return true;
  }

  Future<void> _loadData({
    bool isRefresh = false,
  }) async {
    if (isRefresh) {
      // _addressBookController.pageIndex = 1;
    } else {
      // _addressBookController.pageIndex++;
    }
    // await _addressBookController.getClerkBookLists(index: tabIndex);
  }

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
            child: SideNavigationItemPage(),
          );
        },
      ),
    );
  }

  /// 处理右边视图
  void handleRightView() {}

  /// 右边视图
  Widget rightView() {
    return EasyRefresh(
      /// 下拉刷新
      onRefresh: _refresh,

      /// 上拉加载
      onLoad: _loadData,
      controller: _addressBookController.easyRefreshController,
      child: ListView.builder(
        // itemCount: _addressBookController.collectionList.length,
        itemBuilder: (BuildContext context, int index) {
          return SideNavigationItemPage();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return _addressBookController.tagCodeList.isNotEmpty
          ? DSSidebar(
              items: List<String>.generate(
                _addressBookController.tagCodeList.length,
                (i) => _addressBookController.tagCodeList[i].name ?? "",
              ),
              // active: 1,
              // selectedColor: Colors.black,
              // unSelectColor: Colors.grey,
              // menuHeight: 100,
              menuWidth: 84,
              content: [rightView()],
              change: (selectIndex) {
                tabIndex = selectIndex;
                _loadData(isRefresh: true);
              },
            )
          : Container();
    });
  }

  @override
  void dispose() {
    super.dispose();
  }
}
