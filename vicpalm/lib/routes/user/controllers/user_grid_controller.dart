import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 工作台图标常量
class UserGripController {
  ///
  UserGripController();

  /// 工作台控制器
  final _userBaseController = Get.put(UserController());

  ///
  Function get handlePress => _navRoutersPress;

  /// icon点击判断
  void _navRoutersPress([String? e]) {
    final String merchatCode =
        _userBaseController.currentMerchantInfo.code ?? '';
    final String role = _userBaseController.currentMerchantInfo.role ?? '';
    final String userId =
        _userBaseController.currentMerchantInfo.userId.toString();
    // ignore: avoid_print
    print(merchatCode);
    switch (e) {
      case '设置':
        Get.toNamed<dynamic>(SettingPageKeys.setting);
        break;
      case '人员管理':
        Get.toNamed<dynamic>(MemberManagerPageKeys.memberListFirst,
            parameters: {
              'merchantCode': merchatCode,
              'role': role,
              'userId': userId
            });
        break;
      case '客户数据':
        Get.toNamed<dynamic>(CustomerDataPageKeys.customerData, parameters: {
          'merchantCode': merchatCode,
          'role': role,
          'userId': userId
        });
        break;
      case '分店管理':
        Get.toNamed<dynamic>(SubbranchPageKeys.subbranchPage);
        break;
      case '商品管理':
        Get.toNamed<dynamic>(GoodsManagePageKeys.goodsMange,
            parameters: {'pageType': '商品管理'});
        break;
      case '货源管理':
        Get.toNamed<dynamic>(GoodsManagePageKeys.goodsMange,
            parameters: {'pageType': '货源管理'});
        break;
      case '推广收益':
        Get.toNamed<dynamic>(
          UserPageKeys.promotePage,
          arguments: {
            'currentIndex': '0',
          },
        );
        break;
      case '推广管理':
        Get.toNamed<dynamic>(
          UserPageKeys.promotePage,
          arguments: {
            'currentIndex': '1',
          },
        );
        break;
      case '邀请名片':
        Get.toNamed<dynamic>(UserPageKeys.inviteCardPage);
        break;
      default:
    }
  }

  /// 我的店铺
  List<DSGridItem> _iconInMyStore() {
    return [
      DSGridItem(
        text: "开始直播",
        icon: Iconfont.iconWallet,
        onPress: () {
          _navRoutersPress('开始直播');
        },
      ),
      DSGridItem(
        text: "商品管理",
        icon: DSIcons.photoO,
        badge: "99",
        onPress: () {
          _navRoutersPress('商品管理');
        },
      ),
      DSGridItem(
        text: "订单管理",
        badge: "9",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('订单管理');
        },
      ),
      DSGridItem(
        text: "货源管理",
        badge: "93",
        icon: DSIcons.photoO,
        onPress: () {
          // ignore: avoid_print
          // print('开始直播');
          _navRoutersPress('货源管理');
        },
      ),
    ];
  }

  /// 过滤后的我的店铺
  List<DSGridItem> getIconInMyStore() {
    final List<DSGridItem> tempArray = [];
    const firstRow = [true, true, true, true];
    for (int i = 0; i < 4; i++) {
      if (firstRow[i]) {
        tempArray.add(_iconInMyStore()[i]);
      }
    }

    return tempArray;
  }

  /// 当前自己企业的其他管理
  List<DSGridItem> iconInMerchantManage() {
    return [
      DSGridItem(
        text: "代理管理",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('沙雕');
        },
      ),
      DSGridItem(
        text: "业务团队",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "资料库",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "企业展示",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "发布动态",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('沙雕');
        },
      ),
      DSGridItem(
        text: "企业信息",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "运费模版",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "订单核销",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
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
          _navRoutersPress('沙雕');
        },
      ),
      DSGridItem(
        text: "待核销",
        icon: DSIcons.photoO,
        badge: "919",
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "待发货",
        badge: "9",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "待收获",
        badge: "93",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "售后",
        badge: "3",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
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
          _navRoutersPress('推广收益');
        },
      ),
      DSGridItem(
        text: "推广管理",
        icon: DSIcons.photoO,
        dot: true,
        onPress: () {
          _navRoutersPress('推广管理');
        },
      ),
      DSGridItem(
        text: "邀请名片",
        icon: DSIcons.photoO,
        dot: true,
        onPress: () {
          _navRoutersPress('邀请名片');
        },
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
          _navRoutersPress('沙雕');
        },
      ),
      DSGridItem(
        text: "增值服务",
        icon: DSIcons.photoO,
        badge: "增值",
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "企业搜索",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "合同协议",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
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
          _navRoutersPress('沙雕');
        },
      ),
      DSGridItem(
        text: "企业照片",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "掌创推荐",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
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
          _navRoutersPress('沙雕');
        },
      ),
      DSGridItem(
        text: "企业标杆",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "企业排名",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "版本更新",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
    ];
  }
}
