import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import '../widgets/profile-image.dart';
import '../widgets/grid-title.dart';

/// 我的UI组件骨架
class UserWrap extends StatelessWidget {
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
      buildMyIncome(context),
      buildMyIncome(context),
      buildMyIncome(context)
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
        badge: "Hot",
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
      children: renderMyStore(),
    );
  }

  /// 我的收益
  Widget buildMyIncome(BuildContext context) {
    return GridHasTitle();
  }

  /// 我的订单

  /// 我的推广

  /// 分店管理

  /// 企业切换

  /// 客户数据 By 企业角色

  /// 人员管理 By 企业角色

  /// 帮助中心

  /// 资询广场

  /// 解决方案
}
