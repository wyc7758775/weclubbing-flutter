import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import '../widgets/profile-image.dart';
import '../widgets/grid-title.dart';
import '../controllers/user_grid_controller.dart';

/// 工作台骨架
class UserWrap extends GetView<UserWrapController> {
  /// 控制器
  final _userWrapController = Get.put(UserWrapController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        buildTopBackgroundImage(context),
        Column(
          children: buildContainer(context),
        ),
      ],
    );
  }

  ///
  List<Widget> buildContainer(BuildContext context) {
    return [
      buildUserInfo(context),
      buildMyStore(context),
      buildMyIncome(context),
      buildSprese(context),
      buildHelp(context),
      buildMarket(context),
      buildSolution(context)
    ];
  }

  /// 头顶的背景图
  Widget buildTopBackgroundImage(BuildContext context) {
    return Container(
        // margin: const EdgeInsets.only(top: 60),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 190,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://img1.baidu.com/it/u=253337507,2981296721&fm=26&fmt=auto&gp=0.jpg',
            ),
            fit: BoxFit.cover,
          ),
        ));
  }

  /// 用户/企业信息
  Widget buildUserInfo(BuildContext context) {
    return Container(
        margin: const EdgeInsets.only(top: 60),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            const ProfileImage(
                'https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg'),
            Container(
              margin: const EdgeInsets.only(left: 16),
              child: Text(
                '点头像进入购物车页面哦'.trim(),
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ],
        ));
  }

  /// grid item onPress
  void handlePress([String? e]) {
    // ignore: avoid_print
    print(e);
  }

  /// 我的店铺数据
  List<DSGridItem> renderMyStore() {
    return [
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "文字",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "文字",
        badge: "",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "文字",
        dot: true,
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }

  /// 我的店铺
  Widget buildMyStore(BuildContext context) {
    return GridHasTitle(
      title: '我的店铺',
      subName: '进入主页',
      children: _userWrapController.iconInMyStore(),
    );
  }

  /// 我的订单
  Widget buildMyIncome(BuildContext context) {
    return GridHasTitle(
      title: '我的订单',
      subName: '全部订单',
      columnNum: 5,
      children: _userWrapController.iconInOrder(),
    );
  }

  /// 我的推广
  Widget buildSprese(BuildContext context) {
    return GridHasTitle(
      title: '我的推广',
      columnNum: 2,
      children: _userWrapController.iconInSprese(),
    );
  }

  /// 帮助中心
  Widget buildHelp(BuildContext context) {
    return GridHasTitle(
      title: '帮助中心',
      children: _userWrapController.iconInHelp(),
    );
  }

  /// 资讯广场
  Widget buildMarket(BuildContext context) {
    return GridHasTitle(
      title: '我的推广',
      children: _userWrapController.iconInMarket(),
    );
  }

  /// 解决方案
  Widget buildSolution(BuildContext context) {
    return GridHasTitle(
      title: '我的推广',
      children: _userWrapController.iconInSolution(),
    );
  }
}
