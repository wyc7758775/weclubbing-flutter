import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/promote_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_theme/weclubbing_theme.dart';

/// create by 韦斌 on 2021/11/5 15:10
/// 说明: 推广管理-收入和企业数
class ManageIncomeAndBusinessPage extends StatefulWidget {
  /// 推广管理-收入和企业数
  const ManageIncomeAndBusinessPage({Key? key}) : super(key: key);

  @override
  _ManageIncomeAndBusinessPageState createState() =>
      _ManageIncomeAndBusinessPageState();
}

class _ManageIncomeAndBusinessPageState
    extends State<ManageIncomeAndBusinessPage> {
  /// 控制器
  final _promoteController = Get.find<PromoteController>();

  /// 大标题
  Widget titleView({
    String title = "",
    String subtitle = "",
  }) {
    return Container(
      // color: Colors.indigo,
      color: DSColors.white,
      padding: EdgeInsets.only(
        left: DSCommonStyles.spacingSm,
        top: DSCommonStyles.spacingSm,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              subtitle,
              style: TextStyle(
                fontSize: 12,
                color: context.color_primary,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 收入
  Widget incomeView() {
    final int sum =
        _promoteController.promoterRelationUserInfo.income?.sum ?? 0;
    final int sumYear =
        _promoteController.promoterRelationUserInfo.income?.sumYear ?? 0;
    final int sumMine =
        _promoteController.promoterRelationUserInfo.income?.sumMine ?? 0;
    final int sumYearMine =
        _promoteController.promoterRelationUserInfo.income?.sumYearMine ?? 0;

    final bool status = _promoteController.agentPartnerStatus.status == 1;

    return Column(
      children: [
        Visibility(
          visible: status,
          child: Column(
            children: [
              titleView(
                title: "所有总收益",
                subtitle: "包含旗下推广员带来的收益",
              ),
              Container(
                // color: Colors.orange,
                color: DSColors.white,
                padding: EdgeInsets.only(
                  top: 14,
                  bottom: DSCommonStyles.spacingSm,
                ),
                child: Row(
                  children: [
                    ManageSecondaryTemplate(
                      title: '总收益(元)',
                      value: Util.getPriceInFen2yuan(sum.toString()),
                    ),
                    Container(
                      width: 1,
                      height: 46,
                      color: DSColors.borderColor,
                    ),
                    ManageSecondaryTemplate(
                      title: '总年费收益(元)',
                      value: Util.getPriceInFen2yuan(sumYear.toString()),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Column(
          children: [
            if (status) titleView(title: "我推广的收益"),
            Container(
              // color: Colors.redAccent,
              color: DSColors.white,
              padding: EdgeInsets.only(
                top: 14,
                bottom: DSCommonStyles.spacingSm,
              ),
              child: Row(
                children: [
                  ManageSecondaryTemplate(
                    title: '我的推广总收益(元)',
                    value: Util.getPriceInFen2yuan(sumMine.toString()),
                  ),
                  Container(
                    width: 1,
                    height: 46,
                    color: DSColors.borderColor,
                  ),
                  ManageSecondaryTemplate(
                    title: '我推广的年费(元)',
                    value: Util.getPriceInFen2yuan(sumYearMine.toString()),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  /// 企业数
  Widget enterpriseView() {
    final int count =
        _promoteController.promoterRelationUserInfo.merchant?.count ?? 0;
    final int countYear =
        _promoteController.promoterRelationUserInfo.merchant?.countYear ?? 0;
    final int countMine =
        _promoteController.promoterRelationUserInfo.merchant?.countMine ?? 0;
    final int countYearMine =
        _promoteController.promoterRelationUserInfo.merchant?.countYearMine ??
            0;

    final bool status = _promoteController.agentPartnerStatus.status == 1;

    return Column(
      children: [
        Visibility(
          visible: status,
          child: Column(
            children: [
              titleView(
                title: "所有总入驻",
                subtitle: "包含旗下推广员带来的入驻",
              ),
              Container(
                // color: Colors.orange,
                color: DSColors.white,
                padding: EdgeInsets.only(
                  top: 14,
                  bottom: DSCommonStyles.spacingSm,
                ),
                child: Row(
                  children: [
                    ManageSecondaryTemplate(
                      title: '总入驻(家)',
                      value: count.toString(),
                    ),
                    Container(
                      width: 1,
                      height: 46,
                      color: DSColors.borderColor,
                    ),
                    ManageSecondaryTemplate(
                      title: '总年费入驻(家)',
                      value: countYear.toString(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Column(
          children: [
            if (status) titleView(title: "我自己的入驻"),
            Container(
              // color: Colors.redAccent,
              color: DSColors.white,
              padding: EdgeInsets.only(
                top: 14,
                bottom: DSCommonStyles.spacingSm,
              ),
              child: Row(
                children: [
                  ManageSecondaryTemplate(
                    title: '我推广的总入驻(家)',
                    value: countMine.toString(),
                  ),
                  Container(
                    width: 1,
                    height: 46,
                    color: DSColors.borderColor,
                  ),
                  ManageSecondaryTemplate(
                    title: '总年费入驻(家)',
                    value: countYearMine.toString(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Obx(() {
          return Row(
            children: [
              ManageTabTemplate(
                title: "收入",
                isShow: _promoteController.manageCurrentIndex == 0,
                onTap: () {
                  _promoteController.manageCurrentIndex = 0;
                },
              ),
              ManageTabTemplate(
                title: "企业数",
                isShow: _promoteController.manageCurrentIndex == 1,
                onTap: () {
                  _promoteController.manageCurrentIndex = 1;
                },
              ),
            ],
          );
        }),
        Obx(() {
          return IndexedStack(
            index: _promoteController.manageCurrentIndex,
            children: <Widget>[
              incomeView(),
              enterpriseView(),
            ],
          );
        }),
      ],
    );
  }
}
