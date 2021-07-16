import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:flutter/material.dart';

import '../controllers/user_grid_controller.dart';
import '../widgets/grid_title.dart';
import '../widgets/income_item.dart';
import '../widgets/profile_image.dart';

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
      buildMyOrder(context),
      buildSprese(context),
      buildBranchManage(context),
      buildMemberManage(context),
      buildHelpAndMarketAndSolution(context),
      buildFooter(context)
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

  /// 我的店铺
  Widget buildMyStore(BuildContext context) {
    return Column(children: [
      GridHasTitle(
        title: '我的店铺',
        subName: '进入主页',
        isShowBottomBorder: false,
        children: _userWrapController.iconInMyStore(),
      ),
      Container(
        height: 1,
        color: const Color(0xffF1F2F5),
        margin: const EdgeInsets.symmetric(horizontal: 16),
      ),
      GridHasTitle(
        isShowMarginTop: false,
        isShowTopBorder: false,
        children: _userWrapController.iconInMerchantManage(),
      )
    ]);
  }

  /// 我的收益
  Widget buildMyIncome(BuildContext context) {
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
  Widget buildMyOrder(BuildContext context) {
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

  /// 分店管理
  Widget buildBranchManage(BuildContext context) {
    return GridHasTitle(
        title: '分店管理',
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

  /// 人员管理
  Widget buildMemberManage(BuildContext context) {
    return GridHasTitle(
      title: '人员管理',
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
  Widget buildHelpAndMarketAndSolution(BuildContext context) {
    return Column(children: [
      GridHasTitle(
        title: '帮助中心',
        isShowBottomBorder: false,
        children: _userWrapController.iconInHelp(),
      ),
      GridHasTitle(
        title: '资讯广场',
        isShowMarginTop: false,
        isShowTopBorder: false,
        isShowBottomBorder: false,
        children: _userWrapController.iconInMarket(),
      ),
      GridHasTitle(
        title: '解决方案',
        isShowMarginTop: false,
        isShowTopBorder: false,
        children: _userWrapController.iconInSolution(),
      )
    ]);
  }

  /// 尾巴高度
  Widget buildFooter(BuildContext context) {
    return Container(
      height: 24,
    );
  }
}
