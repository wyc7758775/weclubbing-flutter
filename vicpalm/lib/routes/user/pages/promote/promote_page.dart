import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/promote_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/income/income_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/manage_page.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/promote_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/8/16 16:58
/// 说明: 我的推广
@GetXRouteGetPage(
  name: UserPageKeys.promotePage,
  binding: PromoteBinding,
)
class PromotePage extends StatefulWidget {
  /// 构造函数
  const PromotePage({Key? key}) : super(key: key);

  @override
  _PromotePageState createState() => _PromotePageState();
}

class _PromotePageState extends State<PromotePage>
    with SingleTickerProviderStateMixin {
  final _promoteController = Get.find<PromoteController>();

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.index = _promoteController.currentIndex;
  }

  List<Widget> viewList = [
    const IncomePage(),
    const ManagePage(),
  ];

  List<BottomNavigationBarItem> bottomNavigationBarItems =
      <BottomNavigationBarItem>[
    const BottomNavigationBarItem(
      label: "收益提现",
      icon: Icon(
        Icons.account_balance_wallet_outlined,
      ),
    ),
    const BottomNavigationBarItem(
      label: "我的推广",
      icon: Icon(Icons.perm_identity),
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return DefaultTabController(
        length: 2,
        child: Scaffold(
          // body: viewList[_promoteController.currentIndex],
          body: TabBarView(
            controller: _tabController,
            children: viewList,
            physics: const NeverScrollableScrollPhysics(),
          ),
          bottomNavigationBar: BottomNavigationBar(
            items: bottomNavigationBarItems,
            currentIndex: _promoteController.currentIndex,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: context.color_primary,
            onTap: (index) {
              _tabController.index = index;
              _promoteController.currentIndex = index;
            },
          ),
        ),
      );
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}
