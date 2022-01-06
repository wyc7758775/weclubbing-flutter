import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/settle_in/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_grid_controller.dart';
import 'package:flutter/material.dart';
import 'package:keframe/frame_separate_widget.dart';
import 'package:keframe/size_cache_widget.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

import './user_wrap_switch_merchant.dart';
// ignore: directives_ordering
import '../widgets/grid_title.dart';
import '../widgets/income_item.dart';
import '../../../widgets/avatar_preview/avatar_preview.dart';

/// 工作台 : 想要查看的哪个模块的话，直接搜索对应标题
class UserWrap extends StatefulWidget {
  ///
  const UserWrap({Key? key}) : super(key: key);

  @override
  _UserWrapState createState() => _UserWrapState();
}

class _UserWrapState extends State<UserWrap> {
  final _userController = Get.find<UserController>();

  final _signController = Get.find<SignController>();

  final _userGripController = Get.put(UserGripController());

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
            showLeading: false,
            toolbarInactiveTextColor: Colors.transparent,
            toolbarActiveTextColor: DSColors.black3,
            title: Obx(() => Text(
                  _userController.merchantInfo.name ?? "",
                  // style: const TextStyle(fontSize: 18),
                )),
            actionsBuilder: (
              BuildContext context,
              double shrinkOffset,
              double? minExtent,
              double maxExtent,
              bool overlapsContent,
              double ratio,
            ) {
              return [_buildAction(ratio)];
            },
            background: Stack(
              children: [
                _buildTopBackgroundImage(context),
                _buildHeader(context)
              ],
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
  Widget _buildHeader(BuildContext context) {
    return Obx(() {
      final _mode = Get.find<UserController>().isMerchantMode;
      return Column(
        children: [
          _buildUserInfo(context),
          if (_mode)
            _buildMyStore(context)
          else ...[
            _buildFourRoutesInUser(),
            _buildMyOrder(context),
          ]
        ],
      );
    });

    // return Obx(() =>
    //     headerMap[Get.find<UserController>().isMerchantMode ? 0 : 1] ??
    //     const SizedBox.shrink());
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
              _buildMyIncome(context),
              _buildMyOrder(context),
              _buildSprese(context),
              _buildBranchManage(context),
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
                _buildCheckInBtn(context),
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
                _buildMyIncome(context),
                _buildSprese(context),
                _buildAccessibility(),
              ],
            )),
        FrameSeparateWidget(
            child: Column(
          children: [_buildCheckInBtn(context), _buildFooter()],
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
  Widget _buildAction(double ratio) {
    return GestureDetector(
        onTap: () {
          _userGripController.handlePress('设置');
        },
        child: Container(
          height: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          child: Text(
            '设置',
            style: TextStyle(
              color: Color.lerp(Colors.transparent, DSColors.black3, ratio),
              fontSize: 14,
            ),
          ),
        ));
  }

  /// 头顶的背景图
  Widget _buildTopBackgroundImage(BuildContext context) {
    return Obx(() => SizedBox(
          width: MediaQuery.of(context).size.width,
          height: Get.find<UserController>().isMerchantMode ? 190 : 290,
          child: DSImage.asset(
            Get.find<UserController>().isMerchantMode
                ? 'assets/images/user/user_tab_page/top_bg_b.png'
                : 'assets/images/user/user_tab_page/top_bg_c.png',
            height: Get.find<UserController>().isMerchantMode ? 190 : 290,
            fit: BoxFit.fitWidth,
          ),
        ));
  }

  /// 用户/企业信息
  Widget _buildUserInfo(BuildContext context) {
    return Container(
        padding: EdgeInsets.fromLTRB(
          16,
          MediaQuery.of(context).padding.top + 28,
          16,
          0,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Obx(() {
              if (!_signController.isSignIn) {
                return Expanded(
                  child: DSTouchable(
                    onPress: () {
                      Get.toNamed<dynamic>(SignPageKeys.signIn);
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 60,
                          width: 60,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: DSColors.white,
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: DSImage.asset(
                              'assets/images/user/user_tab_page/def_user_head.png',
                              width: 60,
                              height: 60),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 3),
                          child: Row(
                            children: [
                              SizedBox(
                                width: context.wbSize.s8,
                              ),
                              Text(
                                '未登录',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: context.t18.fw600.color_white(context),
                              ),
                              SizedBox(
                                width: context.wbSize.s15,
                              ),
                              Container(
                                width: 80,
                                height: 28,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    border: Border.all(
                                        width: 1, color: context.color_white),
                                    borderRadius: BorderRadius.circular(14)),
                                child: Text(
                                  '立即登录',
                                  style: context.t12.color_white(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              } else {
                bool isMerchantMode = Get.find<UserController>().isMerchantMode;
                String? headImg = isMerchantMode
                    ? _userController.merchantInfo.headimg
                    : _userController.userInfo.headimg;
                String? name = isMerchantMode
                    ? _userController.merchantInfo.name
                    : _userController.userInfo.nickname;
                String? decoration = isMerchantMode
                    ? _userController.merchantInfo.tagName
                    : "Tel:${_userController.userInfo.phone ?? ""}";

                return Expanded(
                    child: DSTouchable(
                  onPress: () {
                    ///暂时先跳企业，后续根据模式选择
                    Get.toNamed<dynamic>(SettlePageKeys.settleInInfo);
                  },
                  child: Row(
                    children: [
                      AvatarPreview(src: headImg),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(left: 8),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name ?? '',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: context.t18.fw600.color_white(context),
                              ),
                              if (decoration != null)
                                Container(
                                  margin: const EdgeInsets.only(top: 4),
                                  child: Text(
                                    decoration,
                                    style: context.t12.color_white(context),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ));
              }
            }),
            DSTouchable(
                onPress: () {
                  _userGripController.handlePress('客服');
                },
                child: Container(
                  padding: EdgeInsets.all(context.wbSize.s8),
                  alignment: Alignment.center,
                  child: DSImage.asset(
                      'assets/images/user/user_tab_page/icon_service.png',
                      width: context.wbSize.iconSize20,
                      height: context.wbSize.iconSize20,
                      color: context.color_white),
                )),
            DSTouchable(
                onPress: () {
                  _userGripController.handlePress('设置');
                },
                child: Container(
                  padding: EdgeInsets.all(context.wbSize.s8),
                  alignment: Alignment.center,
                  child: DSImage.asset(
                      'assets/images/user/user_tab_page/icon_setting.png',
                      width: context.wbSize.iconSize20,
                      height: context.wbSize.iconSize20,
                      color: context.color_white),
                )),
          ],
        ));
  }

  /// 购物环境 - 用户头像下面的四大主要入口
  Widget _buildFourRoutesInUser() {
    final titles = ["我的收藏", "浏览记录", "购物车", "会员卡"];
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
                    Obx(() {
                      String count = "0";
                      if (index == 0 &&
                          _userController.userStatisticsEntity.favoritesCount !=
                              null) {
                        count =
                            "${_userController.userStatisticsEntity.favoritesCount}";
                      } else if (index == 1 &&
                          _userController
                                  .userStatisticsEntity.browRecordCount !=
                              null) {
                        count =
                            "${_userController.userStatisticsEntity.browRecordCount}";
                      } else if (index == 2 &&
                          _userController.userStatisticsEntity.cartCount !=
                              null) {
                        count =
                            "${_userController.userStatisticsEntity.cartCount}";
                      } else if (index == 3 &&
                          _userController.userStatisticsEntity.vipCardCount !=
                              null) {
                        count =
                            "${_userController.userStatisticsEntity.vipCardCount}";
                      }
                      return Text(
                        count,
                        style: context.t24.fw600.color_white(context),
                      );
                    }),
                    const SizedBox(height: 4),
                    Text(
                      titles[index],
                      style: context.t12.color_white(context),
                    ),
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
  Widget _buildMyStore(BuildContext context) {
    return Obx(() {
      List<DSGridItem> childrenMyStore = _userGripController.getIconInMyStore();
      List<DSGridItem> childrenMgr = _userGripController.iconInMerchantManage();
      if (childrenMyStore.isEmpty && childrenMgr.isEmpty) {
        return Container();
      }
      return _buildContent(
          context,
          Column(children: [
            GridHasTitle(
              title: '我的店铺',
              subName: '进入主页',
              isShowBottomBorder: false,
              children: childrenMyStore,
              handlePressSubName: () {
                _userController.userInfo;
              },
            ),
            if (childrenMyStore.isNotEmpty && childrenMgr.isNotEmpty)
              Container(
                height: 1,
                color: const Color(0xffF1F2F5),
                margin: const EdgeInsets.symmetric(horizontal: 16),
              ),
            GridHasTitle(
              isShowMarginTop: false,
              isShowTopBorder: false,
              children: childrenMgr,
            )
          ]));
    });
  }

  /// 我的收益
  Widget _buildMyIncome(BuildContext context) {
    return _buildContent(
        context,
        GridHasTitle(
          title: '我的收益',
          subName: '进入收益',
          handlePressSubName: () {
            _userGripController.handlePress('我的收益');
          },
          customChildren: Row(
            children: [
              Expanded(
                child: Column(
                  children: [
                    SizedBox(height: context.wbSize.s16),
                    Obx(() {
                      return IncomeItem(
                        contentText: _getWatting()['num'].toString(),
                        unitText: _getWatting()['unit'].toString(),
                        contansText: '可提现金额1',
                      );
                    }),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    SizedBox(height: context.wbSize.s16),
                    Obx(() {
                      return IncomeItem(
                        contentText: _getPending()['num'].toString(),
                        unitText: _getPending()['unit'].toString(),
                        contansText: '未审核/未到账',
                      );
                    }),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    SizedBox(height: context.wbSize.s16),
                    Obx(() {
                      String text =
                          "${_userController.settlementEntity.bankCards ?? 0}";
                      return IncomeItem(
                        contentText: text,
                        unitText: '',
                        contansText: '银行卡',
                      );
                    }),
                  ],
                ),
              ),
            ],
          ),
        ));
  }

  /// 我的订单-用户订单
  Widget _buildMyOrder(BuildContext context) {
    return _buildContent(
        context,
        GridHasTitle(
          title: '我的订单',
          subName: '全部订单',
          columnNum: 5,
          handlePressSubName: () {
            _userGripController.handlePress('全部订单');
          },
          children: _userGripController.iconInOrder(),
        ));
  }

  /// 我的推广
  Widget _buildSprese(BuildContext context) {
    return Obx(() {
      int pending = _userController.settlementEntity.merchantPending ?? 0;
      int incomeWait = _userController.settlementEntity.merchantIncomeWait ?? 0;
      int withdraw = _userController.settlementEntity.merchantWithdraw ?? 0;

      if (_userController.userInfo.myPromoter == true ||
          pending > 0 ||
          incomeWait > 0 ||
          withdraw > 0) {
        return _buildContent(
            context,
            GridHasTitle(
              title: '我的推广',
              columnNum: 4,
              children: _userGripController.iconInSprese(),
            ));
      } else {
        return Container(
          margin: EdgeInsets.only(top: context.wbSize.s12),
          child: DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(UserPageKeys.applyPromote);
            },
            child: DSImage.asset(
              'assets/images/becomepromoter.png',
              width: 351,
              height: 96,
            ),
          ),
        );
      }
    });
  }

  /// 分店管理
  Widget _buildBranchManage(BuildContext context) {
    return Obx(() {
      if (_userController.userInfo.myBranchStore == true) {
        int brancheAmount =
            _userController.mainStoreRadarDataEntity.brancheAmount ?? 0;
        String brancheAmountString =
            Util.unitConvert(brancheAmount / 100)['num'].toString();
        String brancheAmountUnitString =
            Util.unitConvert(brancheAmount / 100)['unit'].toString();
        return _buildContent(
            context,
            GridHasTitle(
                title: '分店管理',
                subName: '查看详情',
                handlePressSubName: () {
                  _userGripController.handlePress('分店管理');
                },
                customChildren: Container(
                  padding: EdgeInsets.only(
                      left: context.wbSize.s16,
                      right: context.wbSize.s16,
                      top: context.wbSize.s12),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: IncomeItem(
                                unitText: brancheAmountUnitString,
                                column: 2,
                                contentText: brancheAmountString,
                                contansText: '总营业额',
                                align: DivAlign.left,
                                erthWidth: 16),
                          ),
                          Expanded(
                            child: IncomeItem(
                                unitText: '间',
                                column: 2,
                                contentText:
                                    "${_userController.mainStoreRadarDataEntity.brancheCount ?? 0}",
                                contansText: '旗下店铺',
                                align: DivAlign.left,
                                erthWidth: 16),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: IncomeItem(
                                unitText: '人',
                                column: 2,
                                contentText:
                                    "${_userController.mainStoreRadarDataEntity.newBrancheCustomerNum ?? 0}",
                                contansText: '本月新增客户',
                                erthWidth: 16,
                                align: DivAlign.left),
                          ),
                          Expanded(
                            child: IncomeItem(
                              unitText: '间',
                              column: 2,
                              contentText:
                                  "${_userController.mainStoreRadarDataEntity.newBrancheCount ?? 0}",
                              contansText: '本月新增店铺',
                              erthWidth: 16,
                              align: DivAlign.left,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )));
      }
      return Container();
    });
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
    return Obx(() {
      if (_userController.userMerchantFunctionEntity.merchantUser == null) {
        return Container();
      }
      return _buildContent(
          context,
          GridHasTitle(
              title: '人员管理',
              subName: '查看详情',
              handlePressSubName: () {
                _userGripController.handlePress('人员管理');
              },
              customChildren: Container(
                  margin: EdgeInsets.only(top: context.wbSize.s12),
                  child: Row(
                    children: [
                      Expanded(
                        child: IncomeItem(
                          unitText: '人',
                          column: 4,
                          contentText:
                              "${_userController.managementSasData.role1Count ?? 0}",
                          contansText: '事业合伙人',
                        ),
                      ),
                      Expanded(
                        child: IncomeItem(
                          unitText: '人',
                          column: 4,
                          contentText:
                              "${_userController.managementSasData.role0Count ?? 0}",
                          contansText: '共享合伙人',
                        ),
                      ),
                      Expanded(
                        child: IncomeItem(
                          unitText: '人',
                          column: 4,
                          contentText:
                              "${_userController.managementSasData.agent ?? 0}",
                          contansText: '代理商',
                        ),
                      ),
                      Expanded(
                        child: IncomeItem(
                          unitText: '人',
                          column: 4,
                          contentText:
                              _userController.customerDataInOverview.toString(),
                          contansText: '客户',
                        ),
                      ),
                    ],
                  ))));
    });
  }

  /// 帮助中心、资讯广场、解决方案
  Widget _buildHelpAndMarketAndSolution() {
    return _buildContent(
        context,
        Column(children: [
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
        ]));
  }

  /// 购物环境 - 辅助功能
  Widget _buildAccessibility() {
    return _buildContent(
        context,
        GridHasTitle(
          title: '辅助功能',
          columnNum: 4,
          children: _userGripController.iconInAccessibility(),
        ));
  }

  /// 入驻按钮
  Widget _buildCheckInBtn(BuildContext context) {
    return Column(children: [
      SizedBox(
        height: context.wbSize.s12,
      ),
      Container(
        margin: EdgeInsets.symmetric(horizontal: DSCommonStyles.spacingMd),
        child: DSTouchable(
          onPress: () {
            ///有未完成支付订单，跳转到分布支付
            if (_userController.userInfo.stepInfo != null &&
                _userController.userInfo.stepInfo!.status != 1) {
              Get.toNamed<dynamic>(SettlePageKeys.settleInStepInfo);
            } else {
              Get.toNamed<dynamic>(SettlePageKeys.settleIn);
            }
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
  }

  /// 获取审核中+未到账
  Map<String, String> _getPending() {
    final int pending = (_userController.settlementEntity.orderPending ?? 0) +
        (_userController.settlementEntity.outstandingOrdersIncome ?? 0);
    final double watting = pending.toDouble();
    return Util.unitConvert(watting / 100);
  }

  /// 模块最外层框框
  Widget _buildContent(BuildContext context, Widget? child) {
    return Container(
      decoration: BoxDecoration(
          color: context.color_white, borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.hardEdge,
      margin: EdgeInsets.only(
          left: context.wbSize.s16,
          right: context.wbSize.s16,
          top: context.wbSize.s16),
      child: child,
    );
  }
}
