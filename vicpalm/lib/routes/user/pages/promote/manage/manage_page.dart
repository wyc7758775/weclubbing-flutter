import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/industry_constant.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/merchant/widget/custom_sliver_delegate.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/promote_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_promoter_relation_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/merchant_item_page.dart';
import 'package:com_weclubbing_vicpalm/widgets/protocol/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

/// create by 韦斌 on 2021/8/16 16:44
/// 说明: 推广管理
class ManagePage extends StatefulWidget {
  /// 构造函数
  const ManagePage({Key? key}) : super(key: key);

  @override
  _ManagePageState createState() => _ManagePageState();
}

class _ManagePageState extends State<ManagePage>
    with SingleTickerProviderStateMixin {
  /// 控制器
  final _promoteController = Get.find<PromoteController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  /// tab列表配置
  final List<String> _incomeAndEnterpriseItemList = ["收入", "企业数"];

  /// tab控制器
  late TabController _tabController;

  ///
  final GlobalKey _globalKey = GlobalKey();

  /// 筛选菜单key
  final GlobalKey _filterMenu = GlobalKey();

  /// CustomScrollView控制器
  final ScrollController _scrollController = ScrollController();

  /// 弹出筛选菜单关闭函数
  Future<void> Function()? cancels;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(
      length: _incomeAndEnterpriseItemList.length,
      vsync: this,
    );
  }

  /// 进度条
  Widget progressView({
    double progress = 0,
  }) {
    // double width = MediaQuery.of(context).size.width;
    double width = 273;

    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          width: width,
          height: 8,
          decoration: BoxDecoration(
            color: DSColors.color_DADEE2,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 10),
          width: progress / 100 * width,
          height: 8,
          decoration: BoxDecoration(
            color: DSColors.primaryColor,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ],
    );
  }

  /// 推广员
  Widget promoterView() {
    return Container(
      // margin: const EdgeInsets.only(
      //   top: 12,
      //   left: 12,
      //   right: 12,
      // ),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 12,
      ),
      color: Colors.white,
      child: Column(
        children: [
          Container(
            height: 49,
            color: Colors.transparent,
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(5),
                  child: DSImage.network(
                    _userController.userInfo.headimg ?? "",
                    width: 49,
                    height: 49,
                  ),
                ),
                const SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _userController.userInfo.nickname ?? "",
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        "代理号: ${_userController.userInfo.promoterCode ?? ""}",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: DSColors.color_767676,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          Row(
            children: [
              const Icon(
                Icons.perm_identity,
                size: 20,
                color: Colors.grey,
              ),
              Flexible(
                child: Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: Text(
                    _promoteController
                                .manageAllData.agentPartnerStatus?.status ==
                            1
                        ? "个人代理"
                        : "推广员",
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(),
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 1,
                ),
                margin: const EdgeInsets.only(left: 8),
                decoration: BoxDecoration(
                  // color: DSColors.primaryColor,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: DSColors.primaryColor),
                ),
                child: Text(
                  "临时",
                  style: TextStyle(
                    fontSize: 10,
                    color: DSColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "0",
                style: TextStyle(
                  color: DSColors.black6,
                ),
              ),
              progressView(progress: 0),
              Text(
                // "${_promoteController.manageAllData.agentPartnerStatus?.yearCount ?? 0}/${_promoteController.manageAllData.agentPartnerStatus?.minYearCount ?? 0}",
                "${_promoteController.manageAllData.agentPartnerStatus?.minYearCount ?? 0}/${_promoteController.manageAllData.agentPartnerStatus?.yearCount ?? 0}",
                style: TextStyle(
                  color: DSColors.black6,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 收入和企业数item
  Widget incomeAndEnterpriseItemView({
    String? label,
    String? amount,
    String? unit = "元",
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label ?? "",
            style: const TextStyle(
              fontWeight: FontWeight.normal,
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(
              top: 7,
            ),
            child: Row(
              children: [
                Flexible(
                  child: Text(
                    amount ?? "",
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  unit ?? "",
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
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
                color: DSColors.primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 收入
  Widget incomeView() {
    final int sum = _promoteController
            .manageAllData.promoterRelationUserInfo?.income?.sum ??
        0;
    final int sumYear = _promoteController
            .manageAllData.promoterRelationUserInfo?.income?.sumYear ??
        0;
    final int sumMine = _promoteController
            .manageAllData.promoterRelationUserInfo?.income?.sumMine ??
        0;
    final int sumYearMine = _promoteController
            .manageAllData.promoterRelationUserInfo?.income?.sumYearMine ??
        0;

    final bool status =
        _promoteController.manageAllData.agentPartnerStatus?.status == 1;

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
                    secondaryTemplate(
                      title: '总收益(元)',
                      value: Util.getPriceInFen2yuan(sum.toString()),
                    ),
                    Container(
                      width: 1,
                      height: 46,
                      color: DSColors.borderColor,
                    ),
                    secondaryTemplate(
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
            titleView(title: "我推广的收益"),
            Container(
              // color: Colors.redAccent,
              color: DSColors.white,
              padding: EdgeInsets.only(
                top: 14,
                bottom: DSCommonStyles.spacingSm,
              ),
              child: Row(
                children: [
                  secondaryTemplate(
                    title: '我的推广总收益(元)',
                    value: Util.getPriceInFen2yuan(sumMine.toString()),
                  ),
                  Container(
                    width: 1,
                    height: 46,
                    color: DSColors.borderColor,
                  ),
                  secondaryTemplate(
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

    // return Column(
    //   crossAxisAlignment: CrossAxisAlignment.start,
    //   children: [
    //     Visibility(
    //       visible:
    //           _promoteController.manageAllData.agentPartnerStatus?.status == 1,
    //       child: Padding(
    //         padding: const EdgeInsets.only(bottom: 10),
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             Row(
    //               children: [
    //                 const Text(
    //                    "所有总收益",
    //                 ),
    //                 Padding(
    //                   padding: EdgeInsets.only(left: DSCommonStyles.spacingSm),
    //                   child: Text(
    //                      "包含旗下推广员带来的收益",
    //                     style: TextStyle(
    //                       fontSize: 10,
    //                       color: DSColors.primaryColor,
    //                     ),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //             Row(
    //               children: [
    //                 incomeAndEnterpriseItemView(
    //                   label: '总收益',
    //                   amount: Util.getPriceInFen2yuan(sum.toString()),
    //                 ),
    //                 const SizedBox(
    //                   width: 10,
    //                 ),
    //                 incomeAndEnterpriseItemView(
    //                   label: '总年费收益',
    //                   amount: Util.getPriceInFen2yuan(sumYear.toString()),
    //                 ),
    //               ],
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //     Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         const Text(
    //            "我的推广收益",
    //         ),
    //         Row(
    //           children: [
    //             incomeAndEnterpriseItemView(
    //               label: '我推广的总收益',
    //               amount: Util.getPriceInFen2yuan(sumMine.toString()),
    //             ),
    //             const SizedBox(
    //               width: 10,
    //             ),
    //             incomeAndEnterpriseItemView(
    //               label: '我推广的年费',
    //               amount: Util.getPriceInFen2yuan(sumYearMine.toString()),
    //             ),
    //           ],
    //         ),
    //       ],
    //     ),
    //   ],
    // );
  }

  /// 企业数
  Widget enterpriseView() {
    final int count = _promoteController
            .manageAllData.promoterRelationUserInfo?.merchant?.count ??
        0;
    final int countYear = _promoteController
            .manageAllData.promoterRelationUserInfo?.merchant?.countYear ??
        0;
    final int countMine = _promoteController
            .manageAllData.promoterRelationUserInfo?.merchant?.countMine ??
        0;
    final int countYearMine = _promoteController
            .manageAllData.promoterRelationUserInfo?.merchant?.countYearMine ??
        0;

    final bool status =
        _promoteController.manageAllData.agentPartnerStatus?.status == 1;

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
                    secondaryTemplate(
                      title: '总入驻(家)',
                      value: count.toString(),
                    ),
                    Container(
                      width: 1,
                      height: 46,
                      color: DSColors.borderColor,
                    ),
                    secondaryTemplate(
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
            titleView(title: "我自己的入驻"),
            Container(
              // color: Colors.redAccent,
              color: DSColors.white,
              padding: EdgeInsets.only(
                top: 14,
                bottom: DSCommonStyles.spacingSm,
              ),
              child: Row(
                children: [
                  secondaryTemplate(
                    title: '我推广的总入驻(家)',
                    value: countMine.toString(),
                  ),
                  Container(
                    width: 1,
                    height: 46,
                    color: DSColors.borderColor,
                  ),
                  secondaryTemplate(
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

    // return Column(
    //   children: [
    //     Visibility(
    //       visible:
    //           _promoteController.manageAllData.agentPartnerStatus?.status == 1,
    //       child: Padding(
    //         padding: const EdgeInsets.only(bottom: 20),
    //         child: Column(
    //           crossAxisAlignment: CrossAxisAlignment.start,
    //           children: [
    //             Row(
    //               children: [
    //                 const Text(
    //                    "所有总入驻",
    //                 ),
    //                 Padding(
    //                   padding: EdgeInsets.only(left: DSCommonStyles.spacingSm),
    //                   child: Text(
    //                      "包含旗下推广员带来的入驻",
    //                     style: TextStyle(
    //                       fontSize: 10,
    //                       color: DSColors.primaryColor,
    //                     ),
    //                   ),
    //                 ),
    //               ],
    //             ),
    //             Row(
    //               children: [
    //                 incomeAndEnterpriseItemView(
    //                   label: '总入驻',
    //                   amount: "$count",
    //                   unit: "家",
    //                 ),
    //                 const SizedBox(
    //                   width: 10,
    //                 ),
    //                 incomeAndEnterpriseItemView(
    //                   label: '总年费入驻',
    //                   amount: "$countYear",
    //                   unit: "家",
    //                 ),
    //               ],
    //             ),
    //           ],
    //         ),
    //       ),
    //     ),
    //     Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: [
    //         const Text(
    //            "我自己的入驻",
    //         ),
    //         Row(
    //           children: [
    //             incomeAndEnterpriseItemView(
    //               label: '我推广的总入驻',
    //               amount: "$countMine",
    //               unit: "家",
    //             ),
    //             const SizedBox(
    //               width: 10,
    //             ),
    //             incomeAndEnterpriseItemView(
    //               label: '总年费入驻',
    //               amount: "$countYearMine",
    //               unit: "家",
    //             ),
    //           ],
    //         ),
    //       ],
    //     ),
    //   ],
    // );
  }

  /// tab模板
  Widget tabTemplate({
    required String title,
    int index = 0,
  }) {
    return Expanded(
      child: InkWell(
        onTap: () {
          _promoteController.manageCurrentIndex = index;
        },
        child: Obx(() {
          return Container(
            height: 44,
            // color: _promoterTeamController.currentIndex == index
            //     ? DSColors.black3
            //     : Colors.deepOrange,
            color: DSColors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: _promoteController.manageCurrentIndex == index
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
                    color: _promoteController.manageCurrentIndex == index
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

  /// 收入和企业数
  Widget incomeAndEnterpriseView() {
    // return Container(
    //   margin: const EdgeInsets.only(
    //     left: 12,
    //     top: 12,
    //     right: 12,
    //   ),
    //   padding: const EdgeInsets.all(12),
    //   decoration: BoxDecoration(
    //     color: Colors.white,
    //     borderRadius: BorderRadius.circular(10),
    //   ),
    //   child: Column(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       // Obx(() {
    //       //   return Row(
    //       //     children:
    //       //         List.generate(_incomeAndEnterpriseItemList.length, (index) {
    //       //       return DSTouchable(
    //       //         onPress: () {
    //       //           _promoteController.manageCurrentIndex = index;
    //       //         },
    //       //         child: Container(
    //       //           padding: EdgeInsets.only(
    //       //             left: index != 0 ? 20 : 0,
    //       //           ),
    //       //           child: Column(
    //       //             children: [
    //       //               Text(
    //       //                  _incomeAndEnterpriseItemList[index],
    //       //               ),
    //       //               Container(
    //       //                 width: 20,
    //       //                 height: 5,
    //       //                 margin: EdgeInsets.only(top: 5),
    //       //                 decoration: BoxDecoration(
    //       //                   color:
    //       //                       index == _promoteController.manageCurrentIndex
    //       //                           ? Colors.blue
    //       //                           : Colors.transparent,
    //       //                   borderRadius: BorderRadius.circular(10),
    //       //                 ),
    //       //               ),
    //       //             ],
    //       //           ),
    //       //         ),
    //       //       );
    //       //     }),
    //       //   );
    //       // }),
    //       // Obx(() {
    //       //   return Padding(
    //       //     padding: const EdgeInsets.only(top: 10),
    //       //     child: IndexedStack(
    //       //       index: _promoteController.manageCurrentIndex,
    //       //       children: <Widget>[
    //       //         incomeView(),
    //       //         enterpriseView(),
    //       //       ],
    //       //     ),
    //       //   );
    //       // }),
    //       TabBar(
    //         tabs: _incomeAndEnterpriseItemList.map((f) {
    //           return Text(f);
    //         }).toList(),
    //         isScrollable: true,
    //         controller: _tabController,
    //         indicatorSize: TabBarIndicatorSize.label,
    //         labelColor: Colors.blue,
    //         unselectedLabelColor: Colors.black,
    //       ),
    //       Obx(() {
    //         return Container(
    //           height:
    //               _promoteController.manageAllData.agentPartnerStatus?.status ==
    //                       1
    //                   ? 160
    //                   : 80,
    //           padding: const EdgeInsets.only(top: 10),
    //           child: TabBarView(
    //             controller: _tabController,
    //             children: [
    //               incomeView(),
    //               enterpriseView(),
    //             ],
    //           ),
    //         );
    //       }),
    //     ],
    //   ),
    // );

    return Column(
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

  /// 过期企业管理
  Widget expiredBusinessView() {
    final viewDataList = <Map<String, Object>>[
      {
        "title": "过期企业管理",
        "hint": "",
        "onTap": () {
          Get.toNamed<dynamic>(UserPageKeys.promoterOverduePage);
        },
      },
    ];

    /// 是否显示代理团队
    if (_promoteController.manageAllData.agentPartnerStatus != null &&
        _promoteController.manageAllData.agentPartnerStatus?.relationAble !=
            null &&
        _promoteController.manageAllData.agentPartnerStatus!.relationAble!) {
      viewDataList.insert(
        0,
        {
          "title": "代理团队",
          "hint": "新功能",
          "onTap": () {
            Get.toNamed<dynamic>(UserPageKeys.promoterTeamPage);
          },
        },
      );
    }

    final List<Widget> viewList = [];

    List.generate(viewDataList.length, (index) {
      viewList.add(
        Container(
          height: 48,
          decoration: BoxDecoration(
            // color: Colors.greenAccent,
            border: Border(
              bottom: BorderSide(
                color: index == viewDataList.length - 1
                    ? Colors.transparent
                    : DSColors.color_E5,
              ),
            ),
          ),
          child: InkWell(
            onTap: viewDataList[index]['onTap'] as Function(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          viewDataList[index]['title'] as String,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.normal,
                          ),
                        ),
                      ),
                      Visibility(
                        visible: (viewDataList[index]['hint'] as String) != "",
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 5),
                          margin:
                              EdgeInsets.only(left: DSCommonStyles.spacingXs),
                          decoration: BoxDecoration(
                            color: Colors.red,
                            borderRadius: BorderRadius.circular(2),
                          ),
                          child: Text(
                            viewDataList[index]['hint'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                  color: Colors.grey.withAlpha(100),
                ),
              ],
            ),
          ),
        ),
      );
    });

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: DSCommonStyles.spacingSm,
      ),
      margin: EdgeInsets.symmetric(
        // horizontal: DSCommonStyles.spacingSm,
        vertical: DSCommonStyles.spacingSm,
      ),
      color: DSColors.white,
      child: Column(
        children: viewList,
      ),
    );
  }

  /// 时间筛选
  Widget getDateTime() {
    return SizedBox(
      height: 48,
      child: Obx(() {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DSTouchable(
              onPress: () {
                _promoteController.timeCurrentIndex = 0;
                final DateTime? maxDate = _promoteController.endDT.isEmpty
                    ? null
                    : DateTime.parse(_promoteController.endDT);
                DSDatetimePicker.show(
                    type: DSDatetimePickerType.date,
                    maxDate: maxDate,
                    onConfirm: (value) {
                      _promoteController.startDT =
                          value.format(format: "yyyy-MM-dd");
                    });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: _promoteController.timeCurrentIndex == 0
                          ? DSColors.primaryColor
                          : DSColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  _promoteController.startDT.isEmpty
                      ? "起始日期"
                      : _promoteController.startDT,
                  style: TextStyle(
                    color: _promoteController.timeCurrentIndex == 0
                        ? DSColors.primaryColor
                        : DSColors.black3,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Text(
                "至",
                style: TextStyle(
                  color: DSColors.black3,
                  fontSize: 15,
                ),
              ),
            ),
            DSTouchable(
              onPress: () {
                _promoteController.timeCurrentIndex = 1;
                final DateTime? minDate = _promoteController.startDT.isEmpty
                    ? null
                    : DateTime.parse(_promoteController.startDT);
                DSDatetimePicker.show(
                    type: DSDatetimePickerType.date,
                    minDate: minDate,
                    onConfirm: (value) {
                      _promoteController.endDT =
                          value.format(format: "yyyy-MM-dd");
                    });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: _promoteController.timeCurrentIndex == 1
                          ? DSColors.primaryColor
                          : DSColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  _promoteController.endDT.isEmpty
                      ? "结束日期"
                      : _promoteController.endDT,
                  style: TextStyle(
                    color: _promoteController.timeCurrentIndex == 1
                        ? DSColors.primaryColor
                        : DSColors.black3,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget getFilter() {
    final List<Widget> viewList = [];
    for (int i = 0; i < _promoteController.filterList.length; i++) {
      final List<Map<String, dynamic>> dataList = _promoteController
          .filterList[i]["dataList"] as List<Map<String, dynamic>>;

      viewList.add(
        Padding(
          padding: EdgeInsets.only(top: DSCommonStyles.spacingSm),
          child: Obx(() {
            return Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _promoteController.filterList[i]["title"].toString(),
                      style: const TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                dataList.isEmpty
                    ? Text(
                        _promoteController.filterList[i]["noTitle"].toString(),
                        style: TextStyle(
                          color: DSColors.black6,
                        ),
                      )
                    : Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: dataList.asMap().keys.map((index) {
                          return DSTagTheme(
                            data: DSTagThemeData(
                              color: index ==
                                      _promoteController.filterList[i]["index"]
                                  ? DSColors.primaryColor.withOpacity(0.2)
                                  : DSColors.color_F8,
                              titleStyle: TextStyle(
                                fontSize: 12,
                                color: index ==
                                        _promoteController.filterList[i]
                                            ["index"]
                                    ? DSColors.primaryColor
                                    : DSColors.black9,
                              ),
                            ),
                            child: DSTag(
                              title: dataList[index]["value"].toString(),
                              click: () {
                                if (index ==
                                    _promoteController.filterList[i]["index"]) {
                                  _promoteController.changeFilterTitle(i, -1);
                                } else {
                                  _promoteController.changeFilterTitle(
                                      i, index);
                                }
                              },
                            ),
                          );
                        }).toList(),
                      ),
              ],
            );
          }),
        ),
      );
    }
    return Column(
      children: viewList,
    );
  }

  /// 筛选菜单栏
  Widget filterMenuBarView() {
    return DSDropdownMenuTheme.merge(
      data: DSDropdownMenuThemeData(
        dropdownMenuBackgroundColor: Colors.transparent,
      ),
      child: DSDropdownMenuButton(
        dropdownMenuBuilder: (_, cancel) {
          cancels = cancel;
          return Container(
            width: MediaQuery.of(context).size.width,
            height: 300,
            color: Colors.white,
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: DSCommonStyles.spacingSm,
                      ),
                      child: Obx(() {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            getDateTime(),
                            getFilter(),
                          ],
                        );
                      }),
                    ),
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: Row(
                    children: [
                      Expanded(
                        child: DSTouchable(
                          onPress: () {
                            _promoteController.handleReset();
                          },
                          child: Container(
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(color: DSColors.color_E5),
                              ),
                            ),
                            child: const Text(
                              "重置",
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: DSTouchable(
                          onPress: () {
                            if (cancels != null) {
                              cancels!();
                            }
                            _promoteController.getData();
                          },
                          child: Container(
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: Colors.blue,
                              border: Border(
                                top: BorderSide(color: Colors.blue),
                              ),
                            ),
                            child: const Text(
                              "完成",
                              style: TextStyle(
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
          // return getFilter();
        },
        builder: (_, show) {
          return GestureDetector(
            onTap: () async {
              // print(
              //     'print 16:15: ${MediaQuery.of(context).padding.top + kToolbarHeight}');
              // final double appBarHeight =
              //     MediaQuery.of(context).padding.top + kToolbarHeight;
              // final renderBox =
              //     _filterMenu.currentContext!.findRenderObject() as RenderBox;
              // print('print 16:18: ${renderBox.localToGlobal(Offset.zero).dy}');
              // print('print 16:23: ${renderBox.globalToLocal(Offset.zero)}');

              if (_globalKey.currentContext!.size!.height != 0) {
                await _scrollController.animateTo(
                  _globalKey.currentContext!.size!.height,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeIn,
                );

                Future.delayed(const Duration(milliseconds: 100), () {
                  show();
                });
              }
            },
            child: Container(
              color: Colors.white,
              height: 50,
              width: MediaQuery.of(context).size.width,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          color: DSColors.primaryColor,
                          borderRadius: BorderRadius.circular(
                            DSCommonStyles.borderMd,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              "总览",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 12,
                              ),
                            ),
                            Icon(
                              Icons.arrow_drop_down_outlined,
                              color: DSColors.white,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Row(
                        children: [
                          Obx(() {
                            return Text(
                              _promoteController.startDT.isEmpty
                                  ? "起始日期"
                                  : _promoteController.startDT,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 15,
                              ),
                            );
                          }),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              "至",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          Obx(() {
                            return Text(
                              _promoteController.endDT.isEmpty
                                  ? "结束日期"
                                  : _promoteController.endDT,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 15,
                              ),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.filter_alt_outlined,
                        size: 15,
                        color: DSColors.black9,
                      ),
                      Text(
                        "筛选",
                        style: TextStyle(
                          color: DSColors.black9,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          );
        },
        activeBuilder: (_, show) {
          return GestureDetector(
            onTap: () {
              // if (_globalKey.currentContext!.size!.height != 0) {
              //   _scrollController.animateTo(
              //     _globalKey.currentContext!.size!.height,
              //     duration: const Duration(milliseconds: 300),
              //     curve: Curves.easeIn,
              //   );
              // }
              show();
            },
            child: SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          color: DSColors.primaryColor,
                          borderRadius: BorderRadius.circular(
                            DSCommonStyles.borderMd,
                          ),
                        ),
                        child: Row(
                          children: [
                            Text(
                              "总览",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 12,
                              ),
                            ),
                            Icon(
                              Icons.arrow_drop_down_outlined,
                              color: DSColors.white,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ),
                      Row(
                        children: [
                          Obx(() {
                            return Text(
                              _promoteController.startDT.isEmpty
                                  ? "起始日期"
                                  : _promoteController.startDT,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 15,
                              ),
                            );
                          }),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: Text(
                              "至",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          Obx(() {
                            return Text(
                              _promoteController.endDT.isEmpty
                                  ? "结束日期"
                                  : _promoteController.endDT,
                              style: TextStyle(
                                color: DSColors.black9,
                                fontSize: 15,
                              ),
                            );
                          }),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.filter_alt_outlined,
                        size: 15,
                        color: DSColors.black9,
                      ),
                      Text(
                        "筛选",
                        style: TextStyle(
                          color: DSColors.black9,
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        elevation: 0.0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(
          color: Colors.black, //修改颜色
        ),
        title: Text(
          "推广管理",
          style: TextStyle(
            color: DSColors.black,
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
        ),
        centerTitle: true,
        actions: [
          DSTouchable(
            onPress: () {
              Get.toNamed<dynamic>(
                ProtocolPageKeys.protocolPage,
                arguments: {
                  "title": "推广说明",
                  "url": IndustryConstant.link_promoterIntroduce
                },
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                "推广说明",
                style: TextStyle(
                  color: DSColors.primaryColor,
                ),
              ),
            ),
          )
        ],
      ),
      body: DSRefresher(
        onRefresh: _promoteController.refreshs,
        onLoad: _promoteController.getData,
        controller: _promoteController.manageRefresher,
        child: CustomScrollView(
          controller: _scrollController,
          slivers: <Widget>[
            SliverToBoxAdapter(
              child: Column(
                key: _globalKey,
                children: [
                  promoterView(),
                  Padding(
                    padding: EdgeInsets.only(top: DSCommonStyles.spacingSm),
                    child: incomeAndEnterpriseView(),
                  ),
                  expiredBusinessView(),
                ],
              ),
            ),
            SliverPersistentHeader(
              pinned: true,
              delegate: CustomSliverDelegate(
                child: Container(
                  key: _filterMenu,
                  width: MediaQuery.of(context).size.width,
                  height: 50,
                  color: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: DSCommonStyles.spacingSm,
                  ),
                  child: filterMenuBarView(),
                ),
                minHeight: 50,
                maxHeight: 50,
              ),
            ),
            // SliverToBoxAdapter(
            //   child: Expanded(
            //     child: DSList<GetPromoterRelationMerchantListResponseData>.list(
            //       listController: _promoteController.listController,
            //       requestNetworkData: _promoteController.getDatas,
            //       itemBuilder: (
            //         GetPromoterRelationMerchantListResponseData item,
            //         int index,
            //       ) {
            //         return MerchantItemPage(
            //           name: item.name,
            //           tagName: item.tagName,
            //           free: item.free,
            //           checkInST: item.checkInST,
            //           checkInET: item.checkInET,
            //           onPress: () {
            //             print('print 09:30: ${item}');
            //           },
            //         );
            //       },
            //     ),
            //   ),
            // ),
            SliverToBoxAdapter(
              child: Obx(() {
                return ListView.builder(
                  shrinkWrap: true,
                  itemCount: _promoteController.merchantList.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (BuildContext context, int index) {
                    final item = _promoteController.merchantList[index];
                    return MerchantItemPage(
                      name: item.name,
                      tagName: item.tagName,
                      free: item.free,
                      checkInST: item.checkInST,
                      checkInET: item.checkInET,
                      onPress: () {
                        print('print 09:30: ${item}');
                      },
                    );
                  },
                );
              }),
            ),
            // SliverToBoxAdapter(
            //   child: ListView.builder(
            //     shrinkWrap: true,
            //     itemCount: (MediaQuery.of(context).size.height -
            //             MediaQuery.of(context).padding.top -
            //             kToolbarHeight) ~/
            //         130,
            //     physics: const NeverScrollableScrollPhysics(),
            //     itemBuilder: (BuildContext context, int index) {
            //       return const SizedBox(
            //         height: 100,
            //         width: 100,
            //         // color: index.isEven ? Colors.blue : Colors.red,
            //       );
            //     },
            //   ),
            // ),
          ],
        ),
      ),
      // body: EasyRefresh(
      //   onLoad: () async {},
      //   onRefresh: () async {},
      //   child: Column(
      //     children: [
      //       Column(
      //         key: _globalKey,
      //         children: [
      //           promoterView(),
      //           incomeAndEnterpriseView(),
      //           expiredBusinessView(),
      //           Container(
      //             margin: const EdgeInsets.only(
      //               left: 12,
      //               top: 12,
      //               right: 12,
      //             ),
      //             width: MediaQuery.of(context).size.width,
      //             height: 48,
      //             color: Colors.blue,
      //           ),
      //         ],
      //       ),
      //       ListView.builder(
      //         shrinkWrap: true,
      //         physics: const NeverScrollableScrollPhysics(),
      //         itemCount: 10,
      //         itemBuilder: (BuildContext context, int index) {
      //           return Container(
      //             width: 100,
      //             height: 100,
      //             margin: const EdgeInsets.only(
      //               top: 10,
      //               left: 12,
      //               right: 12,
      //             ),
      //             color: Colors.red,
      //           );
      //         },
      //       ),
      //       SizedBox(
      //         width: MediaQuery.of(context).size.width,
      //         height: MediaQuery.of(context).size.height,
      //       ),
      //     ],
      //   ),
      // ),
      // body: Stack(
      //   children: [
      //     NotificationListener(
      //       onNotification: (notification) {
      //         if (notification is ScrollUpdateNotification &&
      //             notification.depth == 0) {
      //           double barHeight = 0.0;
      //           if (notification.metrics.pixels > 0) {
      //             barHeight = _globalKey.currentContext!.size!.height;
      //           }
      //
      //           if (notification.metrics.pixels > barHeight) {
      //             _promoteController.isShowFilterBar = true;
      //           } else {
      //             _promoteController.isShowFilterBar = false;
      //           }
      //         }
      //         return true;
      //       },
      //       child: EasyRefresh(
      //         onLoad: () async {},
      //         onRefresh: () async {},
      //         child: Column(
      //           children: [
      //             Column(
      //               key: _globalKey,
      //               children: [
      //                 promoterView(),
      //                 incomeAndEnterpriseView(),
      //                 expiredBusinessView(),
      //               ],
      //             ),
      //             ListView.builder(
      //               shrinkWrap: true,
      //               physics: const NeverScrollableScrollPhysics(),
      //               itemCount: 10,
      //               itemBuilder: (BuildContext context, int index) {
      //                 return Container(
      //                   width: 100,
      //                   height: 100,
      //                   margin: const EdgeInsets.only(top: 10),
      //                   color: Colors.red,
      //                 );
      //               },
      //             )
      //           ],
      //         ),
      //       ),
      //     ),
      //     Obx(() {
      //       return Visibility(
      //         visible: _promoteController.isShowFilterBar,
      //         child: Container(
      //           width: MediaQuery.of(context).size.width,
      //           height: 48,
      //           color: Colors.blue,
      //           // child: Text((_globalKey.currentContext!.size!.height).toString()),
      //         ),
      //       );
      //     }),
      //   ],
      // ),
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
}

class NewUserProgressWidget extends StatelessWidget {
  int progress;
  double width = 200;
  double height = 20;
  double radius = 5;

  NewUserProgressWidget(this.progress);

  @override
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ClipRRect(
          borderRadius: BorderRadius.all(Radius.circular(radius)),
          child: Stack(
            children: <Widget>[
              Container(
                width: width,
                height: height,
                decoration: BoxDecoration(color: Colors.red),
              ),
              Positioned(
                left: 0,
                child: ClipRRect(
                  borderRadius: BorderRadius.all(Radius.circular(radius)),
                  child: Container(
                    width: progress / 100 * width,
                    height: height,
                    decoration: BoxDecoration(color: Colors.amberAccent),
                  ),
                ),
              )
            ],
          )),
    );
  }
}
