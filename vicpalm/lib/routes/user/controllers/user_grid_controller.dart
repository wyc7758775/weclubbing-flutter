import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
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
  void _navRoutersPress([String? e, Map<String, String>? params]) {
    final String merchatCode =
        _userBaseController.currentMerchantInfo.code ?? '';
    final String role = _userBaseController.currentMerchantInfo.role ?? '';
    final String userId =
        _userBaseController.currentMerchantInfo.userId.toString();
    // ignore: avoid_print
    print(e);
    switch (e) {
      case '设置':
        Get.toNamed<dynamic>(SettingPageKeys.setting);
        break;
      case '登录':
        Get.toNamed<dynamic>(SignPageKeys.signInPhone);
        break;
      case '我的收藏':
        Get.toNamed<dynamic>(UserPageKeys.collectionPage);
        break;
      case '浏览记录':
        Get.toNamed<dynamic>(UserPageKeys.browseRecordsPage);
        break;
      case '购物车':
        Get.toNamed<dynamic>(GoodsPageKeys.shoppingCartPage);
        break;
      case '会员卡':
        Get.toNamed<dynamic>(MemberCardManagerKeys.memberCardListManager);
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
      case '我的收益':
        Get.toNamed<dynamic>(UserPageKeys.myProfit);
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

      case '全部订单':
      case '待支付':
      case '待核销':
      case '待发货':
      case '待收获':
        Get.toNamed<dynamic>(OrderPageKeys.orderList, arguments: {
          'index': getOrderListIndex(e.toString()),
          'orderType': OrderBelongToType.user
        });
        break;
      case '售后':
        Get.toNamed<dynamic>(OrderPageKeys.orderAfter);
        break;
      case '订单管理':
        Get.toNamed<dynamic>(OrderPageKeys.orderList,
            arguments: {'index': 0, 'orderType': OrderBelongToType.business});
        break;
      case '收货地址':
        Get.toNamed<dynamic>(AddressPageKeys.receivingAddressPage);
        break;
      case '协议管理':
        Get.toNamed<dynamic>(EsignPageKeys.agreementManagement);
        break;
      case '学习园地':
        Get.toNamed<dynamic>(UserPageKeys.learningFieldPage);
        break;
      case "版本更新":
        Get.toNamed<dynamic>(UserPageKeys.versionUpdate);
        break;
      case "优惠券":
        Get.toNamed<dynamic>(UserPageKeys.couponList);
        break;
      case '运费模板':
        Get.toNamed<dynamic>(UserPageKeys.freightTemplatePage);
        break;
      case '货源广场':
        Get.toNamed<dynamic>(GoodsPageKeys.goodsSourceSquare);
        break;
      case "代理管理":
        Get.toNamed<dynamic>(GoodsManagePageKeys.delegateManageList);
        break;
      case "发布动态":
        Get.toNamed<dynamic>(UserPageKeys.merchantNewsEdit);
        break;
      case "企业展示":
        Get.toNamed<dynamic>(UserPageKeys.merchantNewsList);
        break;
      case '企业排名':
        Get.toNamed<dynamic>(UserPageKeys.corporateRankings);
        break;
      case '成为推广人':
        Get.toNamed<dynamic>(UserPageKeys.promoter);
        break;
      case '业务团队':
        Get.toNamed<dynamic>(BusinessTeamManagerPageKeys.businessTeamManager);
        break;
      case '开始直播':
        Get.toNamed<dynamic>(LivePageKeys.livePush);
        break;
      default:
    }
  }

  /// 获取跳转订单的参数，暂时只用传数字
  int? getOrderListIndex(String name) {
    final Map<String, int> listIndexMap = {
      '全部订单': 0,
      '待支付': 1,
      '待核销': 2,
      '待发货': 3,
      '待收获': 4,
      '售后': 5,
    };

    return listIndexMap[name.toString()];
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
          _navRoutersPress('代理管理');
        },
      ),
      DSGridItem(
        text: "业务团队",
        icon: DSIcons.photoO,
        onPress: () => _navRoutersPress("业务团队"),
      ),
      DSGridItem(
        text: "资料库",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
      DSGridItem(
        text: "企业展示",
        icon: DSIcons.photoO,
        onPress: () => _navRoutersPress("企业展示"),
      ),
      DSGridItem(
        text: "发布动态",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('发布动态');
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
          onPress: () {
            _navRoutersPress('运费模板');
          }),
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
          _navRoutersPress('待支付', {'index': '0'});
        },
      ),
      DSGridItem(
        text: "待核销",
        icon: DSIcons.photoO,
        badge: "919",
        onPress: () {
          _navRoutersPress('待核销');
        },
      ),
      DSGridItem(
        text: "待发货",
        badge: "9",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('待发货');
        },
      ),
      DSGridItem(
        text: "待收获",
        badge: "93",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('待收获');
        },
      ),
      DSGridItem(
        text: "售后",
        badge: "3",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('售后');
        },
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
          _navRoutersPress('货源广场');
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
        onPress: () {
          _navRoutersPress("企业排名");
        },
      ),
      DSGridItem(
        text: "版本更新",
        icon: DSIcons.photoO,
        onPress: _navRoutersPress,
      ),
    ];
  }

  /// 辅助功能
  List<DSGridItem> iconInAccessibility() {
    return [
      DSGridItem(
        text: "收货地址",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('收货地址');
        },
      ),
      DSGridItem(
        text: "版本更新",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('版本更新');
        },
      ),
      DSGridItem(
        text: "分享app",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('分享app');
        },
      ),
      DSGridItem(
        text: "学习园地",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('学习园地');
        },
      ),
      DSGridItem(
        text: "协议管理",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('协议管理');
        },
      ),
      DSGridItem(
        text: "优惠券",
        icon: DSIcons.photoO,
        onPress: () {
          _navRoutersPress('优惠券');
        },
      ),
    ];
  }
}
