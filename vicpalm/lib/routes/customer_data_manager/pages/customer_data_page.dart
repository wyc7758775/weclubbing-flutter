import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/bindings/customer_data_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/controller/customer_data_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/models/customer_chart_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/chart_data_page.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/controller/member_manager_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/customer_data_manager/bindings/customer_data_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: CustomerDataPageKeys.customerData,
    binding: CustomerMemberDataPageBinding)
class CustomerDataPage extends GetView<dynamic> {
  /// 设置控制器
  final _customerMemberDataController =
      Get.find<CustomerMemberDataController>();

  var widgetTitleList = ['总客户量', '近月客户量', '近七日新增客户', '新增客户总数', '新增收益', '累计访问量'];

  Map<String, dynamic> dic = Get.parameters;

  ///当前切换的身份
  MemberType memberType = MemberType.Merchant;

  void _getMoreData(int index) {}

  void tapAction(int index, BuildContext context) {
    // Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
  }

  void getDataFromService() {
    String merchantCode = "";
    if (dic.isNotEmpty && dic["merchantCode"] != null) {
      merchantCode = dic["merchantCode"] as String;
    }
    String userId = "";
    if (dic.isNotEmpty && dic["userId"] != null) {
      userId = dic["userId"] as String;
    }

    ///顶部数据
    if (memberType == MemberType.CareerPartner ||
        memberType == MemberType.SharesPartner) {
      _customerMemberDataController.getMerchantCustomerOverviewAction(
          merchantCode: merchantCode, userId: userId);
    } else {
      _customerMemberDataController.getMerchantCustomerOverviewAction(
          merchantCode: merchantCode);
    }

    ///获取柱状图数据
    _customerMemberDataController.getCustomerChartDataAction(
        merchantCode, "merchant");

    ///获取商家客户列表
    if (memberType == MemberType.Merchant) {
      _customerMemberDataController.getCustomerMerchantListModel(
          merchantCode, "desc", "amount", "1", "10");
    }

    ///获取合伙人客户列表
    if (memberType == MemberType.CareerPartner ||
        memberType == MemberType.SharesPartner) {
      _customerMemberDataController.getCustomerClerkListModel(
          merchantCode, "desc", "amount", "1", "10", userId);
    }
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    if (dic.isNotEmpty) {
      print("页面传值" + dic.toString());
      switch (dic["role"]) {
        case "merchant_owner":
          memberType = MemberType.Merchant;
          break;
        case "clerk_owner":
          memberType = MemberType.Merchant;
          break;
        case "2":
          memberType = MemberType.Merchant;
          break;
        case "clerk_manager":
          memberType = MemberType.CareerPartner;
          break;
        case "1":
          memberType = MemberType.CareerPartner;
          break;
        case "clerk_normal":
          memberType = MemberType.SharesPartner;
          break;
        case "0":
          memberType = MemberType.SharesPartner;
          break;
        default:
          memberType = MemberType.Merchant;
          break;
      }
    }
    getDataFromService();
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("客户数据",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Container(
        padding: EdgeInsets.only(top: 10, left: 12, right: 12),
        child: EasyRefresh(
          onRefresh: () async {
            getDataFromService();
          },
          child: CustomScrollView(
            slivers: <Widget>[
              // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
              // SliverToBoxAdapter(
              //   child: Container(
              //   height: 120,
              //   color: Colors.green,
              //   child: Text('HeaderView',style: TextStyle(color: Colors.red,fontSize: 20),),
              // ),
              // ),

              // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
              SliverFixedExtentList(
                  delegate:
                      SliverChildBuilderDelegate(_buildListItem, childCount: 1),
                  itemExtent: 480.0),

              SliverPadding(
                padding: EdgeInsets.all(5),
              ),

              // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
              Obx(() {
                return SliverToBoxAdapter(
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.white, // 底色
                        border: Border.all(
                          color: Color(0xffffffff), //边框颜色
                          width: 0, //边框宽度
                        ), // 边色与边宽度
                        // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                        borderRadius: BorderRadius.only(
                            topRight: Radius.circular(10),
                            topLeft: Radius.circular(10)), //单独加某一边圆角
                        boxShadow: const [
                          BoxShadow(
                            color: Color(0xfff0f0f0), //阴影颜色
                            blurRadius: 0, //阴影范围
                            spreadRadius: 0, //阴影浓度
                          ),
                        ]),
                    height: memberType == MemberType.Merchant
                        ? (_customerMemberDataController
                                    .customerMerchantList.length >
                                0
                            ? 50
                            : 0)
                        : (_customerMemberDataController
                                    .customerClerkList.length >
                                0
                            ? 50
                            : 0),
                    // color: Colors.white,
                    child: ListTitleHeader(
                        title: "客户概况",
                        subTitle: "查看更多",
                        rightCpnHidden: false,
                        tapAction: () {
                          Get.toNamed<dynamic>(
                              ViewMoreListPageKeys.viewMoreList,
                              parameters: {
                                "memberType": memberType == MemberType.Merchant
                                    ? "CustomerMerchant"
                                    : "CustomerClerk",
                                "merchantCode": dic["merchantCode"] as String,
                                "userId": dic["userId"] as String
                              });
                        }),
                  ),
                );
              }),
              // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
              Obx(() {
                return SliverFixedExtentList(
                    delegate: SliverChildBuilderDelegate(_buildListItemCustomer,
                        childCount: memberType == MemberType.Merchant
                            ? (_customerMemberDataController
                                        .customerMerchantList.length >
                                    3
                                ? 3
                                : _customerMemberDataController
                                    .customerMerchantList.length)
                            : (_customerMemberDataController
                                        .customerClerkList.length >
                                    3
                                ? 3
                                : _customerMemberDataController
                                    .customerClerkList.length)),
                    itemExtent: 180.0);
              }),

              SliverToBoxAdapter(
                child: Container(
                  height: 30,
                  // color: Colors.green,
                  child: Text(
                    '',
                    style: TextStyle(color: Colors.red, fontSize: 20),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 列表项
  Widget _buildListItem(BuildContext context, int index) {
    return Column(
      children: [
        // Obx((){return
        Wrap(
          children: layoutItem(context, index, "title", "subStr"),
        ),
        // ;}),
        Obx(() {
          return Container(
            color: Colors.white,
            height: 300,
            child: ChartDataPage(
              buttonTitle: ["下单/支付", "首次/复购"],
              memberModel:
                  _customerMemberDataController.customerChartDataEntity.value,
            ),
          );
        }),
      ],
    );
  }

  // 列表项
  Widget _buildListItemCustomer(BuildContext context, int index) {
    return GestureDetector(
        onTap: () {
          Get.toNamed<dynamic>(CustomerDataPageKeys.customerDetails,
              arguments: memberType == MemberType.Merchant
                  ? _customerMemberDataController.customerMerchantList[index]
                  : _customerMemberDataController.customerClerkList[index]);
        },
        child: MemberCell(
          cell_index: index,
          itemModel: memberType == MemberType.Merchant
              ? _customerMemberDataController.customerMerchantList[index]
              : _customerMemberDataController.customerClerkList[index],
          memberType: memberType == MemberType.Merchant
              ? MemberType.CustomerMerchant
              : MemberType.CustomerClerk,
          borderRadius: 0,
        ));
  }

  List<Widget> layoutItem(
      BuildContext context, int index, String title, String subStr) {
    // var testList = List<Widget>();
    print(_customerMemberDataController
        .customerOverviewEntity.value.customercount7);
    List<Widget> widgetList = [];
    for (int i = 0; i < widgetTitleList.length; i++) {
      Widget c = Container(
        color: Colors.white,
        width: (MediaQuery.of(context).size.width - 24) / 2,
        height: 60,
        padding: EdgeInsets.only(top: 15),
        child: Column(
          children: [
            Text(widgetTitleList[i],
                maxLines: 1,
                style: TextStyle(color: Color(0xff27292B), fontSize: 13),
                textAlign: TextAlign.left),
            SizedBox(
              height: 5,
            ),
            Obx(() {
              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                      _customerMemberDataController.customerOverviewEntity != null && _customerMemberDataController.customerOverviewEntity.value != null
                          ? (index == 0 && _customerMemberDataController.customerOverviewEntity.value.sumCustomercount != null
                              ? _customerMemberDataController
                                  .customerOverviewEntity.value.sumCustomercount
                                  .toString()
                              : (index == 1 && _customerMemberDataController.customerOverviewEntity.value.customercount30 != null
                                  ? _customerMemberDataController
                                      .customerOverviewEntity
                                      .value
                                      .customercount30
                                      .toString()
                                  : (index == 2 && _customerMemberDataController.customerOverviewEntity.value.customercount7 != null
                                      ? _customerMemberDataController
                                          .customerOverviewEntity
                                          .value
                                          .customercount7
                                          .toString()
                                      : (index == 3 && _customerMemberDataController.customerOverviewEntity.value.customernumToday != null
                                          ? _customerMemberDataController
                                              .customerOverviewEntity
                                              .value
                                              .customernumToday
                                              .toString()
                                          : (index == 4 && _customerMemberDataController.customerOverviewEntity.value.todayIncome != null
                                              ? _customerMemberDataController
                                                  .customerOverviewEntity
                                                  .value
                                                  .todayIncome
                                                  .toString()
                                              : (index == 5 && _customerMemberDataController.customerOverviewEntity.value.views != null ? _customerMemberDataController.customerOverviewEntity.value.views.toString() : "0"))))))
                          : "0",
                      maxLines: 1,
                      style: TextStyle(color: i < 2 ? Color(0xff2E6DFF) : Color(0xffABB1B8), fontSize: index < 2 ? 18 : 15),
                      textAlign: TextAlign.left),
                  Text(i == 4 ? "元" : "人",
                      maxLines: 1,
                      style: TextStyle(
                          color: i < 2 ? Color(0xff2E6DFF) : Color(0xffABB1B8),
                          fontSize: 12),
                      textAlign: TextAlign.left)
                ],
              );
            }),
          ],
        ),
      );
      widgetList.add(c);
    }
    return widgetList;
  }
}
