import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/business_team/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data/pages/customer_data_page.dart';
import 'package:com_weclubbing_vicpalm/routes/esign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods_manage/contants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/live/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/interface.dart';
import 'package:com_weclubbing_vicpalm/routes/order/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/setting/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// 工作台图标常量
class UserGripController {
  ///
  UserGripController();

  /// 工作台控制器
  final _userBaseController = Get.find<UserController>();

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
        Get.toNamed<void>(
          CustomerDataPageKeys.customerDataMemberManager,
          arguments: CustomerDataPageProps(
            merchantCode: merchatCode,
            role: role,
            userId: userId,
          ),
        );
        break;
      case '客户数据':
        Get.toNamed<void>(
          CustomerDataPageKeys.customerData,
          arguments: CustomerDataPageProps(
            merchantCode: merchatCode,
            role: role,
            userId: userId,
          ),
        );
        break;
      case '我的收益':
        Get.toNamed<dynamic>(UserPageKeys.myProfit);
        break;
      case '分店管理':
        Get.toNamed<void>(
          CustomerDataPageKeys.customerDataSubbranch,
        );
        break;
      case '商品管理':
        Get.toNamed<dynamic>(GoodsManagePageKeys.goodsMange);
        break;
      case '货源管理':
        Get.toNamed<dynamic>(GoodsManagePageKeys.productMange,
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
      case '专属小程序':
        Get.toNamed<dynamic>(UserPageKeys.exclusiveMiniPage);
        break;

      case '全部订单':
      case '待支付':
      case '待核销':
      case '待发货':
      case '待收货':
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
        Get.toNamed<dynamic>(AddressPageKeys.receivingAddressPage,
            parameters: {"needBack": "true"});
        break;
      case '企业续费':
        Get.toNamed<dynamic>(SettlePageKeys.settleInUpgrade);
        break;
      case '增值服务':
        Get.toNamed<dynamic>(SettlePageKeys.settleInServices);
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
      case '视频直播':
        [
          Permission.camera,
          Permission.microphone,
        ].request().then((value) {
          final _cameraPermission = value[Permission.camera];
          final _microphonePermission = value[Permission.microphone];
          if (_cameraPermission != null &&
              _cameraPermission.isGranted &&
              _microphonePermission != null &&
              _microphonePermission.isGranted) {
            Get.toNamed<dynamic>(LivePageKeys.liveStart);
            return;
          }
          DSToast.show(
            text: '视频直播需要您同意使用系统相关权限，请重试或进入系统设置页',
            multiline: true,
          );
        });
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
      '待收货': 4,
      '售后': 5,
    };

    return listIndexMap[name.toString()];
  }

  /// 过滤后的我的店铺
  List<DSGridItem> getIconInMyStore() {
    final List<DSGridItem> tempArray = [];
    final List<bool> firstRow = [];
    if (_userBaseController.userInfo.myMerchant != null) {
      if (_userBaseController.userInfo.myMerchant!.live == true) {
        tempArray.add(getDSGridItem(
          text: '视频直播',
          image: 'assets/images/user/user_tab_page/icon_video.png',
          onPressFunc: () {
            _navRoutersPress('视频直播');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.goods == true) {
        tempArray.add(getDSGridItem(
          text: '商品管理',
          image: 'assets/images/user/user_tab_page/icon_business.png',
          onPressFunc: () {
            _navRoutersPress('商品管理');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.order == true) {
        tempArray.add(getDSGridItem(
          text: '订单管理',
          image: 'assets/images/user/user_tab_page/icon_bankcard.png',
          onPressFunc: () {
            _navRoutersPress('订单管理');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.product == true) {
        tempArray.add(getDSGridItem(
          text: '货源管理',
          image: 'assets/images/user/user_tab_page/icon_fabu.png',
          onPressFunc: () {
            _navRoutersPress('货源管理');
          },
        ));
      }
    }
    return tempArray;
  }

  ///
  DSGridItem getDSGridItem(
      {required String text,
      required String image,
      required void Function() onPressFunc,
      String? badge}) {
    return DSGridItem(
      text: text,
      iconWidget: DSImage.asset(image,
          width: Get.context!.wbSize.s24, height: Get.context!.wbSize.s24),
      onPress: onPressFunc,
      badge: badge,
    );
  }

  /// 当前自己企业的其他管理
  List<DSGridItem> iconInMerchantManage() {
    final List<DSGridItem> tempArray = [];
    if (_userBaseController.userInfo.myMerchant != null) {
      if (_userBaseController.userInfo.myMerchant!.agent == true) {
        tempArray.add(getDSGridItem(
          text: '代理管理',
          image: 'assets/images/user/user_tab_page/icon_agent_management.png',
          onPressFunc: () {
            _navRoutersPress('代理管理');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.clerk == true) {
        tempArray.add(getDSGridItem(
          text: '业务团队',
          image: 'assets/images/user/user_tab_page/icon_business_team.png',
          onPressFunc: () {
            _navRoutersPress('业务团队');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.file == true) {
        tempArray.add(getDSGridItem(
          text: '资料库',
          image: 'assets/images/user/user_tab_page/icon_files.png',
          onPressFunc: () {
            _navRoutersPress('资料库');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.news == true) {
        tempArray.add(getDSGridItem(
          text: '企业展示',
          image:
              'assets/images/user/user_tab_page/icon_enterprise_exhibition.png',
          onPressFunc: () {
            _navRoutersPress('企业展示');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.news == true) {
        tempArray.add(getDSGridItem(
          text: '发布动态',
          image: 'assets/images/user/user_tab_page/icon_bankcard.png',
          onPressFunc: () {
            _navRoutersPress('发布动态');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.info == true) {
        tempArray.add(getDSGridItem(
          text: '企业信息',
          image:
              'assets/images/user/user_tab_page/icon_enterprise_information.png',
          onPressFunc: () {
            _navRoutersPress('企业信息');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.template == true) {
        tempArray.add(getDSGridItem(
          text: '运费模板',
          image: 'assets/images/user/user_tab_page/icon_freight_template.png',
          onPressFunc: () {
            _navRoutersPress('运费模板');
          },
        ));
      }
      if (_userBaseController.userInfo.myMerchant!.order == true) {
        tempArray.add(getDSGridItem(
          text: '订单核销',
          image: 'assets/images/user/user_tab_page/icon_qr.png',
          onPressFunc: () {
            _navRoutersPress('订单核销');
          },
        ));
      }
    }
    return tempArray;
  }

  /// 我的订单
  List<DSGridItem> iconInOrder() {
    return [
      DSGridItem(
        text: "待支付",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_daifukuan.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('待支付', {'index': '0'});
        },
      ),
      DSGridItem(
        text: "待核销",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_daihexiao.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('待核销');
        },
      ),
      DSGridItem(
        text: "待发货",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_daifahuo.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('待发货');
        },
      ),
      DSGridItem(
        text: "待收货",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_daishouhuo.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('待收货');
        },
      ),
      DSGridItem(
        text: "售后",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_after_sales.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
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
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_video_tuiguangshouyi.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('推广收益');
        },
      ),
      DSGridItem(
        text: "推广管理",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_tuiguangguanli.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        // dot: true,
        onPress: () {
          _navRoutersPress('推广管理');
        },
      ),
      DSGridItem(
        text: "邀请名片",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_tuiguangguanli.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('邀请名片');
        },
      ),
      DSGridItem(
        text: "专属小程序",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_tuiguangguanli.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('专属小程序');
        },
      ),
    ];
  }

  /// 帮助中心
  List<DSGridItem> iconInHelp() {
    final List<DSGridItem> tempArray = [];
    if (_userBaseController.userInfo.myHelp != null) {
      if (_userBaseController.userInfo.myHelp!.renew == true) {
        tempArray.add(getDSGridItem(
          text: '企业续费',
          image: 'assets/images/user/user_tab_page/icon_xufei.png',
          onPressFunc: () {
            _navRoutersPress('企业续费');
          },
        ));
      }
      if (_userBaseController.userInfo.myHelp!.service == true) {
        tempArray.add(getDSGridItem(
          text: '增值服务',
          image: 'assets/images/user/user_tab_page/icon_zhengzhi.png',
          onPressFunc: () {
            _navRoutersPress('增值服务');
          },
        ));
      }
      if (_userBaseController.userInfo.myHelp!.search == true) {
        tempArray.add(getDSGridItem(
          text: '企业搜索',
          image: 'assets/images/user/user_tab_page/icon_search.png',
          onPressFunc: () {
            _navRoutersPress('企业搜索');
          },
        ));
      }
      if (_userBaseController.userInfo.myHelp!.protocal == true) {
        tempArray.add(getDSGridItem(
          text: '合同协议',
          image: 'assets/images/user/user_tab_page/hetong.png',
          onPressFunc: () {
            _navRoutersPress('合同协议');
          },
        ));
      }
    }
    return tempArray;
  }

  /// 资讯广场
  List<DSGridItem> iconInMarket() {
    final List<DSGridItem> tempArray = [];
    if (_userBaseController.userInfo.mySquare != null) {
      if (_userBaseController.userInfo.mySquare!.product == true) {
        tempArray.add(getDSGridItem(
          text: '货源广场',
          image: 'assets/images/user/user_tab_page/icon_version.png',
          onPressFunc: () {
            _navRoutersPress('货源广场');
          },
        ));
      }
      if (_userBaseController.userInfo.mySquare!.staffing == true) {
        tempArray.add(getDSGridItem(
          text: '企业招聘',
          image: 'assets/images/user/user_tab_page/icon_search_recruit.png',
          onPressFunc: () {
            _navRoutersPress('企业招聘');
          },
        ));
      }
      if (_userBaseController.userInfo.mySquare!.recommend == true) {
        tempArray.add(getDSGridItem(
          text: '掌创推荐',
          image: 'assets/images/user/user_tab_page/icon_zan.png',
          onPressFunc: () {
            _navRoutersPress('掌创推荐');
          },
        ));
      }
    }
    return tempArray;
  }

  /// 解决方案
  List<DSGridItem> iconInSolution() {
    final List<DSGridItem> tempArray = [];
    if (_userBaseController.userInfo.mySolution != null) {
      if (_userBaseController.userInfo.mySolution!.learn == true) {
        tempArray.add(getDSGridItem(
          text: '学习园地',
          image: 'assets/images/user/user_tab_page/icon_xuexiyuandi.png',
          onPressFunc: () {
            _navRoutersPress('学习园地');
          },
        ));
      }
      if (_userBaseController.userInfo.mySolution!.benchmarking == true) {
        tempArray.add(getDSGridItem(
          text: '掌创推荐',
          image: 'assets/images/user/user_tab_page/icon_zan.png',
          onPressFunc: () {
            _navRoutersPress('掌创推荐');
          },
        ));
      }
    }
    tempArray.add(getDSGridItem(
      text: '企业排名',
      image: 'assets/images/user/user_tab_page/qiyepaiming.png',
      onPressFunc: () {
        _navRoutersPress('企业排名');
      },
    ));
    tempArray.add(getDSGridItem(
      text: '版本更新',
      image: 'assets/images/user/user_tab_page/icon_update.png',
      onPressFunc: () {
        _navRoutersPress('版本更新');
      },
    ));
    return tempArray;
  }

  /// 辅助功能
  List<DSGridItem> iconInAccessibility() {
    return [
      DSGridItem(
        text: "收货地址",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_position.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('收货地址');
        },
      ),
      DSGridItem(
        text: "版本更新",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_update.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('版本更新');
        },
      ),
      DSGridItem(
        text: "分享app",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_spread.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('分享app');
        },
      ),
      DSGridItem(
        text: "学习园地",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/icon_xuexiyuandi.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('学习园地');
        },
      ),
      DSGridItem(
        text: "协议管理",
        iconWidget: DSImage.asset('assets/images/user/user_tab_page/hetong.png',
            width: Get.context!.wbSize.s24, height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('协议管理');
        },
      ),
      DSGridItem(
        text: "优惠券",
        iconWidget: DSImage.asset(
            'assets/images/user/user_tab_page/yoiuhuiquan.png',
            width: Get.context!.wbSize.s24,
            height: Get.context!.wbSize.s24),
        onPress: () {
          _navRoutersPress('优惠券');
        },
      ),
    ];
  }
}
