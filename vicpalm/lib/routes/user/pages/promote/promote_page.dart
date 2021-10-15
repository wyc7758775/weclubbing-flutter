import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/promote_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/income/income_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/manage_page.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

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

class _PromotePageState extends State<PromotePage> {
  final _promoteController = Get.find<PromoteController>();

  List<Widget> viewList = [
    const IncomePage(),
    const ManagePage(),
  ];

  List<BottomNavigationBarItem> bottomNavigationBarItems =
      <BottomNavigationBarItem>[
    const BottomNavigationBarItem(
      label: "收益提现",
      icon: Icon(Icons.home),
    ),
    const BottomNavigationBarItem(
      label: "我的推广",
      icon: Icon(Icons.perm_identity),
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Scaffold(
        body: viewList[_promoteController.currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          items: bottomNavigationBarItems,
          currentIndex: _promoteController.currentIndex,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            _promoteController.currentIndex = index;
          },
        ),
      );
    });
  }
}
