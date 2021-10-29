import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/check_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_grid_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import './user_wrap_switch_merchant.dart';
// ignore: directives_ordering
import '../widgets/grid_title.dart';
import '../widgets/income_item.dart';
import '../widgets/profile_image.dart';

/// 工作台 : 想要查看的哪个模块的话，直接搜索对应标题
class UserWrap extends StatefulWidget {
  ///
  const UserWrap({Key? key}) : super(key: key);

  @override
  _UserWrapState createState() => _UserWrapState();
}

class _UserWrapState extends State<UserWrap> {
  final _userController = Get.put(UserController());

  final _userGripController = Get.put(UserGripController());
  final _userInfo = UserController();

  @override
  void initState() {
    super.initState();
    // SchedulerBinding.instance!
    //     .addPostFrameCallback((_) => {_userController.initWidgetBinding()});
  }

  @override
  Widget build(BuildContext context) {
    _userController.hairBigLakeHeight = MediaQuery.of(context).padding.top;
    _userController.getFilterMerchantList();
    // _userController.initWidgetBinding();
    return SizeCacheWidget(
      child: DSRefresher.custom(
        onRefresh: _userController.onRefresh,
        scrollController: _userController.scrollController,
        slivers: [
          DSSliverNavBar(
            transparencyFactor: 4,
            showSafeArea: true,
            toolbarInactiveTextColor: Colors.transparent,
            toolbarInactiveIconColor: Colors.transparent,
            toolbarActiveIconColor: Colors.transparent,
            title: Obx(() => DSText(
                  data: _userController.currentMerchantInfo.name,
                )),
            actions: [_buildAction()],
            background: Stack(
              children: [_buildTopBackgroundImage(), _buildHeader()],
            ),
          ),
          SliverToBoxAdapter(
            child: _buildContainer(context),
          )
        ],
      ),
    );
  }

  /// 工作台和用户信息界面的切换 头部主要区域
  Widget _buildHeader() {
    final Map<int, Widget> headerMap = {
      0: Column(
        children: [
          _buildUserInfo(context),
          _buildMyStore(),
        ],
      ),
      1: Column(
        children: [
          _buildUserInfo(context),
          _buildFourRoutesInUser(),
          _buildMyOrder(),
        ],
      )
    };

    return Obx(() =>
        headerMap[Get.find<UserController>().isMerchantMode ? 0 : 1] ??
        const SizedBox.shrink());
  }

  /// 工作台和用户信息界面的切换 下面的主要区域
  Widget _buildContainer(BuildContext context) {
    final _safe = MediaQuery.of(context).padding.bottom;
    final Widget businessWidget = Column(
      children: [
        FrameSeparateWidget(
          index: 0,
          child: Column(
            children: [
              _buildMyIncome(),
              _buildMyOrder(),
              _buildSprese(),

              _buildBranchManage(),
              _buildSwitchMerchant(), // 切换企业
            ],
          ),
        ),
        FrameSeparateWidget(
            index: 1,
            child: Column(
              children: [
                _buildMemberManage(),
                _buildHelpAndMarketAndSolution(),
                _buildCheckInBtn(),
                _buildFooter()
              ],
            )),
      ],
    );
    final Widget userWidget = Column(
      children: [
        FrameSeparateWidget(
            index: 0,
            child: Column(
              children: [
                _buildMyIncome(),
                _buildSprese(),
                _buildPromoter(
                    myPromoter: _userInfo.userInfo.myPromoter), //成为推广人
                _buildAccessibility(),
              ],
            )),
        FrameSeparateWidget(
            child: Column(
          children: [_buildCheckInBtn(), _buildFooter()],
        )),
      ],
    );

    return Padding(
      padding: EdgeInsets.only(bottom: _safe + 88),
      child: Obx(() => Get.find<UserController>().isMerchantMode
          ? businessWidget
          : userWidget),
    );
  }

  /// 悬浮的目录
  Widget _buildAction() {
    return DSTouchable(
        onPress: () {
          _userGripController.handlePress('设置');
        },
        child: Container(
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          child: DSText(
            style: TextStyle(color: DSColors.black),
            data: '设置'.tr,
          ),
        ));
  }

  /// 头顶的背景图
  Widget _buildTopBackgroundImage() {
    return Obx(() => Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          height: Get.find<UserController>().isMerchantMode ? 190 : 270,
          child: DSImage.asset(
            'assets/images/user/topbg.png',
            height: Get.find<UserController>().isMerchantMode ? 190 : 270,
            fit: BoxFit.cover,
          ),
          // decoration: BoxDecoration(
          //   image: DecorationImage(
          //     image: DSImage.asset(
          //     'assets/images/becomepromoter.png',
          //     height: 100,
          //     fit: BoxFit.cover,
          //   )
          //   // NetworkImage(
          //   //     Get.find<UserController>().isMerchantMode
          //   //         ? 'https://img0.baidu.com/it/u=2986114791,2667770254&fm=26&fmt=auto&gp=0.jpg'
          //   //         : 'https://mmbiz.qpic.cn/mmbiz_jpg/FQr9XGdo463ryvHIkickKsUpybqXyTKvEjrMGFyjVCUhstdHLicWttLKLL5EIvzoMXURlJicJjMMKtKoEXSicRXk3Q/640?wx_fmt=jpeg&tp=webp&wxfrom=5&wx_lazy=1&wx_co=1',
          //   //   ),
          //     // fit: BoxFit.cover,
          //   ),
          // ))
        ));
  }

  /// 用户/企业信息
  Widget _buildUserInfo(BuildContext context) {
    return Container(
        padding: EdgeInsets.fromLTRB(
          16,
          MediaQuery.of(context).padding.top + 28,
          16,
          8,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Obx(() => Row(
                  children: [
                    ProfileImage(src: _userController.userInfo.headimg),
                    Container(
                      margin: const EdgeInsets.only(left: 16),
                      child: DSText(
                        data: _userController.userInfo.nickname ?? '用户昵称',
                        style: TextStyle(color: DSColors.white),
                      ),
                    ),
                  ],
                )),
            Row(
              children: [
                DSIcon(
                  color: DSColors.white,
                  sizeType: DSIconSizeTypes.size24,
                  icon: Iconfont.iconApp,
                  onPress: () {
                    _userGripController.handlePress('登录');
                  },
                ),
                const SizedBox(
                  width: 16,
                ),
                DSIcon(
                  color: DSColors.white,
                  sizeType: DSIconSizeTypes.size24,
                  icon: Iconfont.iconMine,
                  onPress: () {
                    _userGripController.handlePress('客服');
                  },
                ),
                Container(
                  width: 16,
                ),
                DSIcon(
                  color: DSColors.white,
                  sizeType: DSIconSizeTypes.size24,
                  icon: Iconfont.iconSetting,
                  onPress: () {
                    _userGripController.handlePress('设置');
                  },
                ),
              ],
            )
          ],
        ));
  }

  /// 购物环境 - 用户头像下面的四大主要入口
  Widget _buildFourRoutesInUser() {
    final titles = ["我的收藏", "浏览记录", "购物车", "会员卡"];
    final count = [7, 65, 29, 7];
    return SizedBox(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(
            height: 24,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: titles.asMap().keys.map((index) {
              return DSTouchable(
                onPress: () {
                  _userGripController.handlePress(titles[index]);
                },
                child: Column(
                  children: [
                    DSText(
                      data: count[index].toString(),
                      style: TextStyle(fontSize: 24, color: DSColors.white),
                    ),
                    const SizedBox(height: 8),
                    DSText(
                      data: titles[index],
                      style: TextStyle(fontSize: 12, color: DSColors.white),
                    )
                  ],
                ),
              );
            }).toList(),
          )
        ],
      ),
    );
  }

  /// 我的店铺
  Widget _buildMyStore() {
    return Column(children: [
      GridHasTitle(
        title: '我的店铺',
        subName: '进入主页',
        isShowBottomBorder: false,
        children: _userGripController.getIconInMyStore(),
        handlePressSubName: () {
          _userController.userInfo;
        },
      ),
      Container(
        height: 1,
        color: const Color(0xffF1F2F5),
        margin: const EdgeInsets.symmetric(horizontal: 16),
      ),
      GridHasTitle(
        isShowMarginTop: false,
        isShowTopBorder: false,
        children: _userGripController.iconInMerchantManage(),
      )
    ]);
  }

  /// 我的收益
  Widget _buildMyIncome() {
    return GridHasTitle(
      title: '我的收益',
      subName: '进入收益',
      handlePressSubName: () {
        _userGripController.handlePress('我的收益');
      },
      customChildren: Row(
        children: [
          IncomeItem(
            contentText: _getWatting()['num'].toString(),
            unitText: _getWatting()['unit'].toString(),
            contansText: '可提现金额',
          ),
          IncomeItem(
            contentText: _getPending()['num'].toString(),
            unitText: _getPending()['unit'].toString(),
            contansText: '未审核金额',
          ),
          const IncomeItem(
            contentText: '1',
            unitText: '',
            contansText: '银行卡',
          ),
        ],
      ),
    );
  }

  /// 我的订单
  Widget _buildMyOrder() {
    return GridHasTitle(
      title: '我的订单',
      subName: '全部订单',
      columnNum: 5,
      handlePressSubName: () {
        _userGripController.handlePress('全部订单');
      },
      children: _userGripController.iconInOrder(),
    );
  }

  /// 我的推广
  Widget _buildSprese() {
    return GridHasTitle(
      title: '我的推广',
      columnNum: 3,
      children: _userGripController.iconInSprese(),
    );
  }

  /// 分店管理
  Widget _buildBranchManage() {
    return GridHasTitle(
        title: '分店管理',
        subName: '查看详情',
        handlePressSubName: () {
          _userGripController.handlePress('分店管理');
        },
        customChildren: Container(
          padding: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingMd),
          child: Column(
            children: [
              Row(
                children: const [
                  IncomeItem(
                      unitText: '元',
                      column: 2,
                      contentText: '1.74',
                      contansText: '总营业额',
                      align: DivAlign.left,
                      erthWidth: 16),
                  IncomeItem(
                      unitText: '间',
                      column: 2,
                      contentText: '2',
                      contansText: '旗下店铺',
                      align: DivAlign.left,
                      erthWidth: 16),
                ],
              ),
              Container(
                height: 16,
              ),
              Row(
                children: const [
                  IncomeItem(
                      unitText: '人',
                      column: 2,
                      contentText: '2',
                      contansText: '本月新增客户',
                      erthWidth: 16,
                      align: DivAlign.left),
                  IncomeItem(
                    unitText: '间',
                    column: 2,
                    contentText: '0',
                    contansText: '本月新增店铺',
                    erthWidth: 16,
                    align: DivAlign.left,
                  ),
                ],
              ),
            ],
          ),
        ));
  }

  /// 名片企业的切换
  Widget _buildSwitchMerchant() {
    return FrameSeparateWidget(
        index: 4,
        child: SwitchMerchant(
          key: _userController.keyBySwitchMerchant,
          onPressSwtichMerchant: _userController.onPressScrollToSwitchMerchant,
        ));
  }

  /// 人员管理
  Widget _buildMemberManage() {
    return GridHasTitle(
      title: '人员管理',
      subName: '查看详情',
      handlePressSubName: () {
        _userGripController.handlePress('人员管理');
      },
      customChildren: Obx(() => Row(
            children: [
              IncomeItem(
                unitText: '人',
                column: 4,
                contentText:
                    _userController.managementSasData.role1Count.toString(),
                contansText: '事业合伙人',
              ),
              IncomeItem(
                unitText: '人',
                column: 4,
                contentText:
                    _userController.managementSasData.role0Count.toString(),
                contansText: '共享合伙人',
              ),
              IncomeItem(
                unitText: '人',
                column: 4,
                contentText: _userController.managementSasData.agent.toString(),
                contansText: '代理商',
              ),
              IncomeItem(
                unitText: '人',
                column: 4,
                contentText: _userController.customerDataInOverview.toString(),
                contansText: '客户',
              ),
            ],
          )),
    );
  }

  /// 帮助中心、资讯广场、解决方案
  Widget _buildHelpAndMarketAndSolution() {
    return Column(children: [
      GridHasTitle(
        title: '帮助中心',
        isShowBottomBorder: false,
        children: _userGripController.iconInHelp(),
      ),
      GridHasTitle(
        title: '资讯广场',
        isShowMarginTop: false,
        isShowTopBorder: false,
        isShowBottomBorder: false,
        children: _userGripController.iconInMarket(),
      ),
      GridHasTitle(
        title: '解决方案',
        isShowMarginTop: false,
        isShowTopBorder: false,
        children: _userGripController.iconInSolution(),
      )
    ]);
  }

  /// 购物环境 - 辅助功能
  Widget _buildAccessibility() {
    return GridHasTitle(
      title: '辅助功能',
      columnNum: 4,
      children: _userGripController.iconInAccessibility(),
    );
  }

  /// 入驻按钮
  Widget _buildCheckInBtn() {
    return Column(children: [
      const SizedBox(
        height: 16,
      ),
      Container(
        margin: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingMd),
        child: DSTouchable(
          onPress: () {
            Get.toNamed<dynamic>(CheckInPageKeys.checkInSelect);
          },
          child: DSImage.asset(
            'assets/images/merchant_enter_btn.png',
          ),
        ),
      )
    ]);
  }

  /// 尾巴高度
  Widget _buildFooter() {
    return Container(
      height: 24,
    );
  }

  /// 获取可提现金额
  Map<String, String> _getWatting() {
    final double watting =
        (_userController.settlementEntity.waiting ?? 0).toDouble();
    return Util.unitConvert(watting / 100);
    // return {'num': '0', 'unit': '元'};
  }

  /// 获取审核中金额
  Map<String, String> _getPending() {
    final int pending = (_userController.settlementEntity.pending ?? 0) +
        (_userController.settlementEntity.outstandingOrdersIncome ?? 0);
    final double watting = pending.toDouble();
    return Util.unitConvert(watting / 100);
  }

  Widget _buildPromoter({required bool? myPromoter}) {
    if (myPromoter != null && myPromoter) {
      return TextButton(
        onPressed: () {
          Get.toNamed<dynamic>(UserPageKeys.promoter);
        },
        child: Container(
          margin: const EdgeInsets.only(top: 10),
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(10.0)),
            color: Colors.blue,
          ),
          height: 90,
          width: 340,
          child: DSImage.asset(
            'assets/images/becomepromoter.png',
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
      );
    } else {
      return Container();
    }
  }
}
