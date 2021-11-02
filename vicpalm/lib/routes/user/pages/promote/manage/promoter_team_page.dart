import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/promoter_team_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promoter_team_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/promoters_item_page.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
export 'package:com_weclubbing_vicpalm/routes/user/bindings/promoter_team_binding.dart';

/// create by 韦斌 on 2021/9/6 14:54
/// 说明: 代理团队
@GetXRouteGetPage(
  name: UserPageKeys.promoterTeamPage,
  binding: PromoterTeamBinding,
)
class PromoterTeamPage extends StatefulWidget {
  /// 构造函数
  const PromoterTeamPage({Key? key}) : super(key: key);

  @override
  _PromoterTeamPageState createState() => _PromoterTeamPageState();
}

class _PromoterTeamPageState extends State<PromoterTeamPage>
    with SingleTickerProviderStateMixin {
  /// 控制器
  final _promoterTeamController = Get.find<PromoterTeamController>();

  /// tab控制器
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: ["收入", "企业数"].length,
      vsync: this,
    );
  }

  /// 一级模板
  Widget firstTemplate({
    required String title,
    required String value,
  }) {
    return Expanded(
      child: Container(
        // color: Colors.orange,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: DSColors.black6,
              ),
            ),
            const SizedBox(
              height: 4,
            ),
            Text(
              value,
              maxLines: 1,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 二级模板
  Widget secondaryTemplate({
    required String title,
    required String value,
  }) {
    return Expanded(
      child: Container(
        // color: Colors.red,
        height: 46,
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 12,
                color: DSColors.black6,
              ),
            ),
            const SizedBox(
              height: 4,
            ),
            Text(
              value,
              maxLines: 1,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 收入
  Widget incomeView() {
    final income = _promoterTeamController.teamInfo.income;
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 162,
      child: Column(
        children: [
          firstTemplate(
            title: "代理团队总收益(元)",
            value: Util.getPriceInFen2yuan(
              (income?.sum ?? "0.00").toString(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                secondaryTemplate(
                  title: "一级年费收益(元)",
                  value: Util.getPriceInFen2yuan(
                    (income?.sumYearLower ?? "0.00").toString(),
                  ),
                ),
                Container(
                  width: 1,
                  height: 46,
                  color: DSColors.borderColor,
                ),
                secondaryTemplate(
                  title: "二级年费收益(元)",
                  value: Util.getPriceInFen2yuan(
                    (income?.sumYearLowerUnder ?? "0.00").toString(),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 企业
  Widget merchantView() {
    final merchant = _promoterTeamController.teamInfo.merchant;

    return Container(
      width: MediaQuery.of(context).size.width,
      height: 162,
      child: Column(
        children: [
          firstTemplate(
            title: '代理团队总入驻(家)',
            value: (merchant?.count ?? 0).toString(),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                secondaryTemplate(
                  title: "一级年费入驻(家)",
                  value: (merchant?.countYearLower ?? 0).toString(),
                ),
                Container(
                  width: 1,
                  height: 46,
                  color: DSColors.borderColor,
                ),
                secondaryTemplate(
                  title: "二级年费入驻(家)",
                  value: (merchant?.countYearLowerUnder ?? 0).toString(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// tab模板
  Widget tabTemplate({
    required String title,
    int index = 0,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          _promoterTeamController.currentIndex = index;
        },
        child: Obx(() {
          return Container(
            height: 44,
            // color: _promoterTeamController.currentIndex == index
            //     ? DSColors.black3
            //     : Colors.deepOrange,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: _promoterTeamController.currentIndex == index
                        ? DSColors.primaryColor
                        : DSColors.black,
                  ),
                ),
                const SizedBox(
                  height: 4,
                ),
                Container(
                  width: 20,
                  height: 3,
                  decoration: BoxDecoration(
                    color: _promoterTeamController.currentIndex == index
                        ? DSColors.primaryColor
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageWidget(
      titleLabel: "代理团队",
      body: SafeArea(
        child: DSList<GetUserTeamListResponseData>.list(
          requestNetworkData: _promoterTeamController.getUserTeamLists,
          itemBuilder: (GetUserTeamListResponseData item, int index) {
            return PromotersItemView(
              headImg: item.headimg ?? "",
              nickname: item.nickname,
              mobile: item.mobile,
              isPartner: item.partner == 1,
              promoters: item.promoters.toString(),
              merchants: item.merchants.toString(),
              onPress: () {
                Get.toNamed<dynamic>(
                  UserPageKeys.proxyDetailsPage,
                  arguments: {"item": item},
                );
              },
            );
            return GestureDetector(
              onTap: () {
                Get.toNamed<dynamic>(
                  UserPageKeys.proxyDetailsPage,
                  arguments: {"item": item},
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: DSCommonStyles.spacingSm,
                  vertical: DSCommonStyles.spacingMd,
                ),
                decoration: BoxDecoration(
                  color: DSColors.white,
                  borderRadius: BorderRadius.circular(5),
                ),
                child: Column(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: DSImage.network(
                            item.headimg ?? "",
                            width: 49,
                            height: 49,
                          ),
                        ),
                        const SizedBox(
                          width: 8,
                        ),
                        Expanded(
                          child: Container(
                            height: 49,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.nickname ?? "",
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Tel: ${item.mobile}",
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: DSColors.color_767676,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 1,
                          ),
                          margin: EdgeInsets.only(
                            right: DSCommonStyles.spacingSm,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: DSColors.primaryColor,
                            ),
                            borderRadius: BorderRadius.circular(11),
                          ),
                          child: Text(
                            "临时",
                            style: TextStyle(
                              color: DSColors.primaryColor,
                            ),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: DSColors.color_FF6300.withOpacity(0.1),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(9),
                              topRight: Radius.circular(2),
                              bottomLeft: Radius.circular(2),
                              bottomRight: Radius.circular(9),
                            ),
                          ),
                          child: Text(
                            "推广人",
                            style: TextStyle(
                              color: DSColors.color_FF6300,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: DSCommonStyles.spacingMd,
                    ),
                    Row(
                      children: [
                        Text(
                          "旗下推广员: ${item.promoters}人",
                          style: TextStyle(
                            fontSize: 12,
                            color: DSColors.black6,
                          ),
                        ),
                        SizedBox(
                          width: DSCommonStyles.spacingMd * 2,
                        ),
                        Text(
                          "入驻企业: ${item.merchants} 家",
                          style: TextStyle(
                            fontSize: 12,
                            color: DSColors.black6,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
          header: Container(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    tabTemplate(
                      title: "收入",
                      index: 0,
                    ),
                    tabTemplate(
                      title: "企业数",
                      index: 1,
                    ),
                  ],
                ),
                Obx(() {
                  return IndexedStack(
                    index: _promoterTeamController.currentIndex,
                    children: <Widget>[
                      incomeView(),
                      merchantView(),
                    ],
                  );
                }),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 12,
                  color: DSColors.color_F8,
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 48,
                  alignment: Alignment.center,
                  child: Obx(() {
                    return Text(
                      "旗下人数 ${_promoterTeamController.teamCount}",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: DSColors.black9,
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
