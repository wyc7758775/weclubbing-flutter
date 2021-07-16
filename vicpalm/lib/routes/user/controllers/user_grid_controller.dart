import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

/// 工作台图标常量
class UserWrapController extends GetxController {
  /// 初始化
  UserWrapController();

  /// icon点击判断
  void handlePress([String? e]) {
    // ignore: avoid_print
    print(e);
  }

  /// 我的店铺
  List<DSGridItem> iconInMyStore() {
    return [
      DSGridItem(
        text: "开始直播",
        icon: DSIcons.photoO,
        onPress: () {
          // ignore: avoid_print
          // print('开始直播');
          handlePress('开始直播');
        },
      ),
      DSGridItem(
        text: "商品管理",
        icon: DSIcons.photoO,
        badge: "99",
        onPress: () {
          // ignore: avoid_print
          // print('开始直播');
          handlePress('商品管理');
        },
      ),
      DSGridItem(
        text: "订单管理",
        badge: "9",
        icon: DSIcons.photoO,
        onPress: () {
          // ignore: avoid_print
          // print('开始直播');
          handlePress('订单管理');
        },
      ),
      DSGridItem(
        text: "货源管理",
        badge: "93",
        icon: DSIcons.photoO,
        onPress: () {
          // ignore: avoid_print
          // print('开始直播');
          handlePress('货源管理');
        },
      ),
    ];
  }

  /// 当前自己企业的其他管理
  List<DSGridItem> iconInMerchantManage() {
    return [
      DSGridItem(
        text: "代理管理",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "业务团队",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "资料库",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "企业展示",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "发布动态",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "企业信息",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "运费模版",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "订单核销码",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }

  /// 我的订单
  List<DSGridItem> iconInOrder() {
    return [
      DSGridItem(
        text: "待支付",
        icon: DSIcons.photoO,
        badge: "9",
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "待核销",
        icon: DSIcons.photoO,
        badge: "99",
        onPress: handlePress,
      ),
      DSGridItem(
        text: "待发货",
        badge: "9",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "待收获",
        badge: "93",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "售后",
        badge: "3",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }

  /// 我的推广
  List<DSGridItem> iconInSprese() {
    return [
      DSGridItem(
        text: "推广收益",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "推广管理",
        icon: DSIcons.photoO,
        dot: true,
        onPress: handlePress,
      )
    ];
  }

  /// 帮助中心
  List<DSGridItem> iconInHelp() {
    return [
      DSGridItem(
        text: "企业续费",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "增值服务",
        icon: DSIcons.photoO,
        badge: "增值",
        onPress: handlePress,
      ),
      DSGridItem(
        text: "企业搜索",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "合同协议",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }

  /// 资讯广场
  List<DSGridItem> iconInMarket() {
    return [
      DSGridItem(
        text: "货源广场",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "企业照片",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "掌创推荐",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }

  /// 解决方案
  List<DSGridItem> iconInSolution() {
    return [
      DSGridItem(
        text: "学习园地",
        icon: DSIcons.photoO,
        onPress: () {
          handlePress('沙雕');
        },
      ),
      DSGridItem(
        text: "企业标杆",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "企业排名",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
      DSGridItem(
        text: "版本更新",
        icon: DSIcons.photoO,
        onPress: handlePress,
      ),
    ];
  }
}
