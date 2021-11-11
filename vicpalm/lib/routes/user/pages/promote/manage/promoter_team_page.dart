import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/promoter_team_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promoter_team_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/promoters_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/promote_common.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/promoter_team_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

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
                ManageSecondaryTemplate(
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
                ManageSecondaryTemplate(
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
                ManageSecondaryTemplate(
                  title: "一级年费入驻(家)",
                  value: (merchant?.countYearLower ?? 0).toString(),
                ),
                Container(
                  width: 1,
                  height: 46,
                  color: DSColors.borderColor,
                ),
                ManageSecondaryTemplate(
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
          },
          header: Container(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Obx(() {
                  return Row(
                    children: [
                      ManageTabTemplate(
                        title: "收入",
                        isShow: _promoterTeamController.currentIndex == 0,
                        onTap: () {
                          _promoterTeamController.currentIndex = 0;
                        },
                      ),
                      ManageTabTemplate(
                        title: "企业数",
                        isShow: _promoterTeamController.currentIndex == 1,
                        onTap: () {
                          _promoterTeamController.currentIndex = 1;
                        },
                      ),
                    ],
                  );
                }),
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
