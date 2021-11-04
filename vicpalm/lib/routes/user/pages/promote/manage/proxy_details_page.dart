import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/common.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/proxy_details_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/proxy_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_lower_team_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_merchant_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/promote/manage/get_user_team_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/merchant_item_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/promote/manage/promoters_item_page.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/tag/tag.dart';
import 'package:weclubbing_design/widgets/tag/tag_theme.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

export 'package:com_weclubbing_vicpalm/routes/user/bindings/proxy_details_binding.dart';
export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

/// create by 韦斌 on 2021/11/1 14:49
/// 说明: 代理人详情
@GetXRouteGetPage(
  name: UserPageKeys.proxyDetailsPage,
  binding: ProxyDetailsBinding,
)
class ProxyDetailsPage extends StatefulWidget {
  /// 构造函数
  const ProxyDetailsPage({Key? key}) : super(key: key);

  @override
  _ProxyDetailsPageState createState() => _ProxyDetailsPageState();
}

class _ProxyDetailsPageState extends State<ProxyDetailsPage> {
  /// 控制器
  final _proxyDetailsController = Get.find<ProxyDetailsController>();

  ///
  final GlobalKey _globalKey = GlobalKey();

  /// 筛选菜单key
  final GlobalKey _filterMenu = GlobalKey();

  /// CustomScrollView控制器
  final ScrollController _scrollController = ScrollController();

  /// 路由参数
  final dynamic info = Get.arguments;

  /// 弹出筛选菜单关闭函数
  Future<void> Function()? cancels;

  /// tab模板
  Widget tabTemplate({
    required String title,
    Function? onPress,
    bool isShow = false,
  }) {
    return Expanded(
      child: DSTouchable(
        onPress: () {
          if (onPress != null) {
            onPress();
          }
        },
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: 44,
          // color: _promoterTeamController.currentIndex == index
          //     ? DSColors.black3
          //     : Colors.deepOrange,
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isShow ? DSColors.primaryColor : DSColors.black,
                  fontWeight: isShow ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              const SizedBox(
                height: 4,
              ),
              Container(
                width: 20,
                height: 3,
                decoration: BoxDecoration(
                  color: isShow ? DSColors.primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 一级模板
  Widget firstTemplate({
    required String title,
    required String value,
  }) {
    return Expanded(
      child: Container(
        color: DSColors.white,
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
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 用户信息
  Widget userInfoView() {
    var item = GetUserTeamListResponseData();
    if (info["item"] != null) {
      item = info["item"] as GetUserTeamListResponseData;
    }

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: DSCommonStyles.spacingMd,
        horizontal: DSCommonStyles.spacingSm,
      ),
      color: DSColors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: DSImage.network(
              item.headimg ?? "",
              width: 49,
              height: 49,
              fit: BoxFit.cover,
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
                    item.nickname ?? "用户名",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    item.partner == 1 ? "代理人" : "推广员",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      color: DSColors.black6,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (item.partner == 1)
            Container(
              margin: const EdgeInsets.only(left: 8),
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 1,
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
        ],
      ),
    );
  }

  /// 收入
  Widget incomeView() {
    final income = _proxyDetailsController.lowerInfo.income;

    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.symmetric(
        vertical: 16,
      ),
      child: Row(
        children: [
          firstTemplate(
            title: "TA给我的年费收益(元)",
            value: Util.getPriceInFen2yuan(
              (income?.sumUserYear ?? "0.00").toString(),
            ),
          ),
          Container(
            width: 1,
            height: 46,
            color: DSColors.borderColor,
          ),
          firstTemplate(
            title: "TA二级给我的年费收益(元)",
            value: Util.getPriceInFen2yuan(
              (income?.sumLowerYear ?? "0.00").toString(),
            ),
          ),
        ],
      ),
    );
  }

  /// 企业数
  Widget merchantView() {
    final merchant = _proxyDetailsController.lowerInfo.merchant;

    return Container(
      color: DSColors.white,
      padding: const EdgeInsets.symmetric(
        vertical: 16,
      ),
      child: Row(
        children: [
          firstTemplate(
            title: "TA的年费入驻(家)",
            value: (merchant?.countUserYear ?? "0").toString(),
          ),
          Container(
            width: 1,
            height: 46,
            color: DSColors.borderColor,
          ),
          firstTemplate(
            title: "TA二级的年费入驻(家)",
            value: (merchant?.countLowerYear ?? "0").toString(),
          ),
        ],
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
                _proxyDetailsController.timeCurrentIndex = 0;
                final DateTime? maxDate = _proxyDetailsController.endDT.isEmpty
                    ? null
                    : DateTime.parse(_proxyDetailsController.endDT);
                DSDatetimePicker.show(
                  type: DSDatetimePickerType.date,
                  maxDate: maxDate,
                  onConfirm: (value) {
                    _proxyDetailsController.startDT =
                        value.format(format: "yyyy-MM-dd");
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: _proxyDetailsController.timeCurrentIndex == 0
                          ? DSColors.primaryColor
                          : DSColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  _proxyDetailsController.startDT.isEmpty
                      ? "起始日期"
                      : _proxyDetailsController.startDT,
                  style: TextStyle(
                    color: _proxyDetailsController.timeCurrentIndex == 0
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
                style: TextStyle(color: DSColors.black3, fontSize: 14),
              ),
            ),
            DSTouchable(
              onPress: () {
                _proxyDetailsController.timeCurrentIndex = 1;
                final DateTime? minDate =
                    _proxyDetailsController.startDT.isEmpty
                        ? null
                        : DateTime.parse(_proxyDetailsController.startDT);
                DSDatetimePicker.show(
                  type: DSDatetimePickerType.date,
                  minDate: minDate,
                  onConfirm: (value) {
                    _proxyDetailsController.endDT =
                        value.format(format: "yyyy-MM-dd");
                  },
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: _proxyDetailsController.timeCurrentIndex == 1
                          ? DSColors.primaryColor
                          : DSColors.borderColor,
                    ),
                  ),
                ),
                child: Text(
                  _proxyDetailsController.endDT.isEmpty
                      ? "结束日期"
                      : _proxyDetailsController.endDT,
                  style: TextStyle(
                    color: _proxyDetailsController.timeCurrentIndex == 1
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
    for (int i = 0; i < _proxyDetailsController.filterList.length; i++) {
      final List<Map<String, dynamic>> dataList = _proxyDetailsController
          .filterList[i]["dataList"] as List<Map<String, dynamic>>;

      viewList.add(
        Padding(
          padding: EdgeInsets.only(top: DSCommonStyles.spacingSm),
          child: Obx(() {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      _proxyDetailsController.filterList[i]["title"].toString(),
                      style: TextStyle(
                        color: DSColors.black3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                dataList.isEmpty
                    ? Text(
                        _proxyDetailsController.filterList[i]["noTitle"]
                            .toString(),
                        style: TextStyle(
                          color: DSColors.black6,
                        ),
                      )
                    : Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: dataList.asMap().keys.map(
                          (index) {
                            return DSTagTheme(
                              data: DSTagThemeData(
                                color: index ==
                                        _proxyDetailsController.filterList[i]
                                            ["index"]
                                    ? DSColors.primaryColor.withOpacity(0.2)
                                    : DSColors.color_F8,
                                titleStyle: TextStyle(
                                  fontSize: 12,
                                  color: index ==
                                          _proxyDetailsController.filterList[i]
                                              ["index"]
                                      ? DSColors.primaryColor
                                      : DSColors.black9,
                                ),
                              ),
                              child: DSTag(
                                title: dataList[index]["value"].toString(),
                                click: () {
                                  if (index ==
                                      _proxyDetailsController.filterList[i]
                                          ["index"]) {
                                    _proxyDetailsController.changeFilterTitle(
                                        i, -1);
                                  } else {
                                    _proxyDetailsController.changeFilterTitle(
                                        i, index);
                                  }
                                },
                              ),
                            );
                          },
                        ).toList(),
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
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          getDateTime(),
                          getFilter(),
                        ],
                      ),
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
                            _proxyDetailsController.startDT = "";
                            _proxyDetailsController.endDT = "";
                            _proxyDetailsController.timeCurrentIndex = 0;
                            _proxyDetailsController.handleReset();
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
                            if (_proxyDetailsController.startDT.isNotEmpty ||
                                _proxyDetailsController.endDT.isNotEmpty) {
                              if (_proxyDetailsController.startDT.isEmpty) {
                                DSToast.show(text: "起始日期为空");
                                return;
                              }
                              if (_proxyDetailsController.endDT.isEmpty) {
                                DSToast.show(text: "结束日期为空");
                                return;
                              }
                            }

                            if (cancels != null) {
                              cancels!();
                            }

                            // _proxyDetailsController.getData();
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
              show();
            },
            child: Container(
              color: DSColors.white,
              height: 48,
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
                              _proxyDetailsController.startDT.isEmpty
                                  ? "起始日期"
                                  : _proxyDetailsController.startDT,
                              style: TextStyle(
                                color: DSColors.black6,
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
                                color: DSColors.black6,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          Obx(() {
                            return Text(
                              _proxyDetailsController.endDT.isEmpty
                                  ? "结束日期"
                                  : _proxyDetailsController.endDT,
                              style: TextStyle(
                                color: DSColors.black6,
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
                          color: DSColors.black6,
                          fontSize: 13,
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
              height: 48,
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
                              _proxyDetailsController.startDT.isEmpty
                                  ? "起始日期"
                                  : _proxyDetailsController.startDT,
                              style: TextStyle(
                                color: DSColors.black6,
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
                                color: DSColors.black6,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          Obx(() {
                            return Text(
                              _proxyDetailsController.endDT.isEmpty
                                  ? "结束日期"
                                  : _proxyDetailsController.endDT,
                              style: TextStyle(
                                color: DSColors.black6,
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
                          color: DSColors.black6,
                          fontSize: 13,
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

  /// 统计视图
  Widget countView({
    String text = "",
  }) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: 48,
      alignment: Alignment.center,
      color: DSColors.white,
      child: Text(
        text,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: DSColors.black9,
        ),
      ),
    );
  }

  /// 入驻企业
  Widget settledEnterpriseView() {
    return Column(
      children: [
        Container(
          color: DSColors.white,
          padding: EdgeInsets.symmetric(
            horizontal: DSCommonStyles.spacingSm,
          ),
          child: filterMenuBarView(),
        ),
        countView(text: "入驻${_proxyDetailsController.userMerchantCount}家"),
        Expanded(
          child: DSList<GetUserMerchantListResponseData>.list(
            requestNetworkData: _proxyDetailsController.getUserMerchantLists,
            itemBuilder: (GetUserMerchantListResponseData item, int index) {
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
          ),
        ),
      ],
    );
  }

  /// 旗下推广员
  Widget subsidiaryPromotersView() {
    return Column(
      children: [
        countView(text: "旗下人数 ${_proxyDetailsController.userLowerTeamCount}"),
        Expanded(
          child: DSList<GetUserLowerTeamListResponseData>.list(
            requestNetworkData: _proxyDetailsController.getUserLowerTeamLists,
            itemBuilder: (GetUserLowerTeamListResponseData item, int index) {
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
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var item = GetUserTeamListResponseData();
    if (info["item"] != null) {
      item = info["item"] as GetUserTeamListResponseData;
    }

    return PageWidget(
      titleLabel: item.partner == 1 ? "代理人详情" : "推广员详情",
      body: SafeArea(
        child: Column(
          children: [
            userInfoView(),
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Obx(() {
                return Row(
                  children: [
                    tabTemplate(
                      title: "收入",
                      isShow: _proxyDetailsController.firstIndex == 0,
                      onPress: () {
                        _proxyDetailsController.firstIndex = 0;
                      },
                    ),
                    tabTemplate(
                      title: "企业数",
                      isShow: _proxyDetailsController.firstIndex == 1,
                      onPress: () {
                        _proxyDetailsController.firstIndex = 1;
                      },
                    ),
                  ],
                );
              }),
            ),
            Obx(() {
              return IndexedStack(
                index: _proxyDetailsController.firstIndex,
                children: <Widget>[
                  incomeView(),
                  merchantView(),
                ],
              );
            }),
            Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Obx(() {
                return Row(
                  children: [
                    tabTemplate(
                      title: "入驻企业",
                      isShow: _proxyDetailsController.secondIndex == 0,
                      onPress: () {
                        _proxyDetailsController.secondIndex = 0;
                      },
                    ),
                    tabTemplate(
                      title: "旗下推广员",
                      isShow: _proxyDetailsController.secondIndex == 1,
                      onPress: () {
                        _proxyDetailsController.secondIndex = 1;
                      },
                    ),
                  ],
                );
              }),
            ),
            Expanded(
              child: Obx(() {
                return IndexedStack(
                  index: _proxyDetailsController.secondIndex,
                  children: <Widget>[
                    settledEnterpriseView(),
                    subsidiaryPromotersView(),
                  ],
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
