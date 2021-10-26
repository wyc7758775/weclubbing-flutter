import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/uploader/aliyun_oss_uploader.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(name: HomePageKeys.homeIconfont)
class HomeTabIconfontPage extends StatefulWidget {
  ///
  const HomeTabIconfontPage({Key? key}) : super(key: key);

  @override
  _HomeTabIconfontPageState createState() => _HomeTabIconfontPageState();
}

class _HomeTabIconfontPageState extends State<HomeTabIconfontPage>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    super.build(context);
    const size = 120.0;
    const iconSize = 60.0;
    final crossAxisCount = (MediaQuery.of(context).size.width ~/ size).floor();
    final children = <Widget>[];
    final icons = _iconfontIcons.keys.toList();
    for (var i = 0; i < icons.length; i++) {
      final _iconKey = icons[i];
      final _icon = _iconfontIcons[_iconKey];
      children.add(
        Container(
          width: size,
          height: size,
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: iconSize,
                height: iconSize,
                child: DSIcon(
                  icon: _icon,
                  color: Colors.blue,
                  size: 40,
                  dot: (i + 1) % 3 == 0,
                  badge: (i + 1) % 5 == 0 ? (i + 1).toString() : null,
                  onPress: (i + 1) % 2 == 0 ? () {} : null,
                  onLongPress: (i + 1) % 2 == 0 ? () {} : null,
                ),
              ),
              DSText(data: _iconKey),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: DSNavBar(
        titleText: '图标集',
        showLeading: false,
        actions: [
          Obx(
            () => Container(
              padding: const EdgeInsets.only(right: 16),
              child: DSButton(
                text: _signController.isSignIn
                    ? _userController.userInfo.nickname
                    : '登录',
                type: DSButtonType.primary,
                onPress: gotoSignInPhone,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          AliyunOssUploader(
            props: DSUploaderProps(
              columnNum: 1,
              showUploadWhenMaxCount: false,
              value: [],
              maxCount: 1,
              uploadWidget: Container(
                width: 100,
                height: 100,
                color: Colors.red,
              ),
              gridThemeData: const DSGridThemeData(itemHeight: 100),
            ),
            onPress: (value, item, index) {
              print('onPress: $value $item $index');
            },
            onRemove: (value, item) {
              print('onRemove: $value $item');
            },
            onChange: (value) {
              print('onChange: $value');
            },
            onChangeItem: (value, index) {
              print('onChangeItem: $value $index');
            },
            onChangeUploading: (value) {
              print('onChangeUploading: $value');
            },
            onChangeSuccess: (value) {
              print('onChangeSuccess: $value');
            },
            onChangeError: (value) {
              print('onChangeError: $value');
            },
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: crossAxisCount,
              children: children,
            ),
          ),
        ],
      ),
      // body: GridView.count(
      //   crossAxisCount: crossAxisCount,
      //   children: children,
      // ),
    );
  }

  /// 登录
  void gotoSignInPhone() {
    Get.toNamed<void>(SignPageKeys.signInPhone);
  }
}

/// 所有图标
final _iconfontIcons = <String, IconData>{
  'iconSubtract': Iconfont.iconSubtract,
  'iconStudy': Iconfont.iconStudy,
  'iconTeam': Iconfont.iconTeam,
  'iconTobeDelivered': Iconfont.iconTobeDelivered,
  'iconTick': Iconfont.iconTick,
  'iconTobePay': Iconfont.iconTobePay,
  'iconWallet': Iconfont.iconWallet,
  'iconVirtual': Iconfont.iconVirtual,
  'iconUnresceive': Iconfont.iconUnresceive,
  'iconTobeUsed': Iconfont.iconTobeUsed,
  'iconWarehouse': Iconfont.iconWarehouse,
  'iconUpdate': Iconfont.iconUpdate,
  'iconWorkbench': Iconfont.iconWorkbench,
  'iconZXbank': Iconfont.iconZXbank,
  'iconXYbank': Iconfont.iconXYbank,
  'iconZGbank': Iconfont.iconZGbank,
  'iconAdd': Iconfont.iconAdd,
  'iconWriteOff': Iconfont.iconWriteOff,
  'iconAdd1': Iconfont.iconAdd1,
  'icon3Dpic': Iconfont.icon3Dpic,
  'iconZSbank': Iconfont.iconZSbank,
  'iconVideo': Iconfont.iconVideo,
  'iconApplets': Iconfont.iconApplets,
  'iconBusinesscardShare': Iconfont.iconBusinesscardShare,
  'iconBenchmarking': Iconfont.iconBenchmarking,
  'iconAftersales': Iconfont.iconAftersales,
  'iconBancard': Iconfont.iconBancard,
  'iconBusiness': Iconfont.iconBusiness,
  'iconCall': Iconfont.iconCall,
  'iconApp': Iconfont.iconApp,
  'iconCashoutRecord': Iconfont.iconCashoutRecord,
  'iconCompanyPage': Iconfont.iconCompanyPage,
  'iconContact': Iconfont.iconContact,
  'iconCompany': Iconfont.iconCompany,
  'iconCompanyRank': Iconfont.iconCompanyRank,
  'iconEarnMoney': Iconfont.iconEarnMoney,
  'iconDataAnalysis': Iconfont.iconDataAnalysis,
  'iconElite': Iconfont.iconElite,
  'iconCompanyManage': Iconfont.iconCompanyManage,
  'iconCollect': Iconfont.iconCollect,
  'iconEnter': Iconfont.iconEnter,
  'iconFiles': Iconfont.iconFiles,
  'iconEnterpriseSearch': Iconfont.iconEnterpriseSearch,
  'iconEnterpriseInformation': Iconfont.iconEnterpriseInformation,
  'iconFlow': Iconfont.iconFlow,
  'iconGroupChat': Iconfont.iconGroupChat,
  'iconHistory': Iconfont.iconHistory,
  'iconFreighttemplate': Iconfont.iconFreighttemplate,
  'iconID': Iconfont.iconID,
  'iconHXbank': Iconfont.iconHXbank,
  'iconHot': Iconfont.iconHot,
  'iconHome': Iconfont.iconHome,
  'iconIncome': Iconfont.iconIncome,
  'iconIDcar': Iconfont.iconIDcar,
  'iconIncrease': Iconfont.iconIncrease,
  'iconJSbank': Iconfont.iconJSbank,
  'iconJTbank': Iconfont.iconJTbank,
  'iconMessage': Iconfont.iconMessage,
  'iconMore': Iconfont.iconMore,
  'iconMore2': Iconfont.iconMore2,
  'iconLearninggarden': Iconfont.iconLearninggarden,
  'iconManager': Iconfont.iconManager,
  'iconPFbank': Iconfont.iconPFbank,
  'iconPhysical': Iconfont.iconPhysical,
  'iconPicture': Iconfont.iconPicture,
  'iconOder': Iconfont.iconOder,
  'iconPlus': Iconfont.iconPlus,
  'iconPublish': Iconfont.iconPublish,
  'iconQuestion': Iconfont.iconQuestion,
  'iconPulldown': Iconfont.iconPulldown,
  'iconRecommend': Iconfont.iconRecommend,
  'iconRedEnvelopes': Iconfont.iconRedEnvelopes,
  'iconPromotion': Iconfont.iconPromotion,
  'iconSaleEarning': Iconfont.iconSaleEarning,
  'iconSearch': Iconfont.iconSearch,
  'iconShareBack': Iconfont.iconShareBack,
  'iconResources': Iconfont.iconResources,
  'iconSetting': Iconfont.iconSetting,
  'iconSharingCard': Iconfont.iconSharingCard,
  'iconScan': Iconfont.iconScan,
  'iconSaleValume': Iconfont.iconSaleValume,
  'iconShoppingCart': Iconfont.iconShoppingCart,
  'iconSourseOfGoods': Iconfont.iconSourseOfGoods,
  'iconProfit': Iconfont.iconProfit,
  'iconMSbank': Iconfont.iconMSbank,
  'iconSpread': Iconfont.iconSpread,
  'iconMine': Iconfont.iconMine,
  'iconNYbank': Iconfont.iconNYbank,
  'iconPosition': Iconfont.iconPosition,
};
