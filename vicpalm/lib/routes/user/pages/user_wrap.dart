import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/user_wrap_switch_merchant_list.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import './user_wrap_switch_merchant.dart';
// ignore: directives_ordering
import '../widgets/grid_title.dart';
import '../widgets/income_item.dart';
import '../widgets/profile_image.dart';

/// 工作台
class UserWrap extends StatelessWidget {
  /// 基本操作控制器
  final _userController = Get.put(UserController());

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        EasyRefresh.custom(
          onRefresh: _userController.onRefresh,
          scrollController: _userController.scrollController,
          slivers: [
            ExtendedSliverAppbar(
              toolBarColor: DSColors.white,
              toolbarHeight: 44,
              leading: const SizedBox.shrink(),
              title: _buildTitle(context),
              background: Stack(
                children: [
                  _buildTopBackgroundImage(),
                  Column(
                    children: [
                      _buildUserInfo(context),
                      _buildMyStore(),
                    ],
                  )
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  _buildMyIncome(),
                  _buildMyOrder(),
                  _buildSprese(),
                  _buildBranchManage(),
                  _buildSwitchMerchant(),
                  _buildMemberManage(),
                  _buildHelpAndMarketAndSolution(),
                  _buildFooter()
                ],
              ),
            )
          ],
        ),
        Obx(() => SwitchMerchantList(
            isShowMerchantScreen: _userController.isShowSwitchMerchantList,
            refHandle: _userController.onPressPopSwitchMerchantList))
      ],
    );
  }

  /// 悬浮的目录
  Widget _buildTitle(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width,
      decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xffe5e5e5)))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 48,
          ),
          DSText(
            data: '我的',
            style: TextStyle(color: DSColors.color_27292B),
          ),
          DSTouchable(
              onPress: () {
                _userController.handlePress('设置');
              },
              child: Container(
                height: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DSText(
                      style: TextStyle(color: DSColors.color_27292B),
                      data: '设置'.tr,
                    )
                  ],
                ),
              ))
        ],
      ),
    );
  }

  /// 头顶的背景图
  Widget _buildTopBackgroundImage() {
    _userController.initWidgetBinding();
    return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        height: 190,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://img0.baidu.com/it/u=2986114791,2667770254&fm=26&fmt=auto&gp=0.jpg',
            ),
            fit: BoxFit.cover,
          ),
        ));
  }

  /// 用户/企业信息
  Widget _buildUserInfo(BuildContext context) {
    return Container(
        margin: const EdgeInsets.only(top: 60),
        // padding: const EdgeInsets.symmetric(horizontal: 16),
        padding: EdgeInsets.fromLTRB(
          16,
          MediaQuery.of(context).padding.top - 15,
          16,
          0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const ProfileImage(
                    'https://img.pic88.com/preview/2020/10/08/16021093225f7e3f8a5e466.jpg'),
                Container(
                  margin: const EdgeInsets.only(left: 16),
                  child: Text(
                    '狗不理包子'.trim(),
                    style: TextStyle(color: DSColors.white),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                DSIcon(
                  color: DSColors.white,
                  sizeType: DSIconSizeTypes.size24,
                  icon: Iconfont.iconMine,
                  onPress: () {
                    _userController.handlePress('客服');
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
                    // Get.toNamed<dynamic>(UserPageKeys.setting);
                    _userController.handlePress('设置');
                  },
                ),
              ],
            )
          ],
        ));
  }

  /// 我的店铺
  Widget _buildMyStore() {
    return Column(children: [
      GridHasTitle(
        title: '我的店铺',
        subName: '进入主页',
        isShowBottomBorder: false,
        children: _userController.getIconInMyStore(),
      ),
      Container(
        height: 1,
        color: const Color(0xffF1F2F5),
        margin: const EdgeInsets.symmetric(horizontal: 16),
      ),
      GridHasTitle(
        isShowMarginTop: false,
        isShowTopBorder: false,
        children: _userController.iconInMerchantManage(),
      )
    ]);
  }

  /// 我的收益
  Widget _buildMyIncome() {
    return GridHasTitle(
      title: '我的收益',
      subName: '进入收益',
      customChildren: Row(
        children: const [
          IncomeItem(
            unitText: '万',
            contansText: '可提现金额',
          ),
          IncomeItem(
            unitText: '元',
            contansText: '未审核金额',
          ),
          IncomeItem(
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
      children: _userController.iconInOrder(),
    );
  }

  /// 我的推广
  Widget _buildSprese() {
    return GridHasTitle(
      title: '我的推广',
      columnNum: 2,
      children: _userController.iconInSprese(),
    );
  }

  /// 分店管理
  Widget _buildBranchManage() {
    return GridHasTitle(
        title: '分店管理',
        subName: '查看详情',
        handlePressSubName: () {
          _userController.handlePress('分店管理');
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
    return SwitchMarchant(
        key: _userController.keyBySwitchMerchant,
        onPressSwtichMerchant: _userController.onPressScrollToSwitchMerchant);
  }

  /// 人员管理
  Widget _buildMemberManage() {
    return GridHasTitle(
      title: '人员管理',
      subName: '查看详情',
      handlePressSubName: () {
        _userController.handlePress('人员管理');
      },
      customChildren: Row(
        children: const [
          IncomeItem(
            unitText: '人',
            column: 4,
            contentText: '1030',
            contansText: '事业合伙人',
          ),
          IncomeItem(
            unitText: '人',
            column: 4,
            contentText: '200',
            contansText: '共享合伙人',
          ),
          IncomeItem(
            unitText: '人',
            column: 4,
            contentText: '122',
            contansText: '代理商',
          ),
          IncomeItem(
            unitText: '人',
            column: 4,
            contentText: '122',
            contansText: '客户',
          ),
        ],
      ),
    );
  }

  /// 帮助中心、资讯广场、解决方案
  Widget _buildHelpAndMarketAndSolution() {
    return Column(children: [
      GridHasTitle(
        title: '帮助中心',
        isShowBottomBorder: false,
        children: _userController.iconInHelp(),
      ),
      GridHasTitle(
        title: '资讯广场',
        isShowMarginTop: false,
        isShowTopBorder: false,
        isShowBottomBorder: false,
        children: _userController.iconInMarket(),
      ),
      GridHasTitle(
        title: '解决方案',
        isShowMarginTop: false,
        isShowTopBorder: false,
        children: _userController.iconInSolution(),
      )
    ]);
  }

  /// 尾巴高度
  Widget _buildFooter() {
    return Container(
      height: 24,
    );
  }
}
