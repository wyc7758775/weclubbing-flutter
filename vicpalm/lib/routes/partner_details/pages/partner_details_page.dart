import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/chart_data_page.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/controller/member_manager_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/bindingd/partner_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/controller/partner_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/models/career_partner_details_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/pages/member_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

///
@GetXRouteGetPage(
    name: PartnerDetailsPageKeys.partnerDetails,
    binding: PartnerDetailsPageBinding)
class PartnerDetailsPage extends GetView<dynamic> {
  Map<String, dynamic> dic = Get.parameters;
  MemberListModelList partnerModel = Get.arguments as MemberListModelList;

  // /// 设置控制器
  // final _memberManagerController = Get.find<MemberManagerController>();
  /// 设置控制器
  final _partnerDetailsController = Get.find<PartnerDetailsController>();

  PartnerDetailsPage({Key? key}) : super(key: key);

  ///
  var widgetTitleList = ['总获取金额', '拥有合伙人', '新增合伙人', '商品/商铺分享数', '直播分享数'];

  void _getMoreData(int index) {
    //   Future.delayed(Duration(milliseconds: 300)).then((e) {
    //     setState(() {
    //       /*往集合里添加10条数据*/
    //       indexs.addAll(List.generate(10, (i) {
    //         return index + i;
    //       }));
    //     });
    //   });
    // }
  }

  void tapAction(int index, BuildContext context) {
    // Get.toNamed<dynamic>(SettingPageKeys.versionDsc);
  }

  void getDataFromService() {
    if (partnerModel.role == "1") {
      _partnerDetailsController.getCareerPartnerDetails(
          merchantCode: partnerModel.merchantCode.toString(),
          userId: partnerModel.userId.toString(),
          merchantUserId: "");
      // print("事业合伙人entity"+ (_partnerDetailsController.careerPtnData.value as CareerPartnerDetailsModelEntity).userName!);
    }

    if (partnerModel.role == "0") {
      _partnerDetailsController.getSharesPartnerDetails(
          merchantCode: partnerModel.merchantCode.toString(),
          userId: partnerModel.userId.toString(),
          merchantUserId: "");
      // print("共享合伙人entity"+ (_partnerDetailsController.careerPtnData.value as CareerPartnerDetailsModelEntity).userName!);
    }

    ///当前合伙人role！=0时
    ///获取和合伙人列表
    if (partnerModel.role != "0") {
      _partnerDetailsController.getClerkListWith(
          merchantCode: partnerModel.merchantCode.toString(),
          orderBy: "desc",
          orderValue: "amount",
          role: "0",
          index: 1,
          limit: 10,
          parentUserId: partnerModel.userId.toString());
    }
    //parentUserId事业合伙人userId

    ///获取合伙人客户列表
    _partnerDetailsController.getCustomerClerkListModel(
        partnerModel.merchantCode.toString(),
        "desc",
        "time",
        "1",
        "10",
        partnerModel.userId.toString());
  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    getDataFromService();
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("合伙人概况",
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
              SliverToBoxAdapter(
                child: Container(
                  height: 88,
                  // color: Colors.green,
                  child: MemberDetailsHeader(
                    memberType: dic["memberType"] == "CareerPartner"
                        ? MemberType.CareerPartner
                        : MemberType.SharesPartner,
                    memberModel: partnerModel,
                  ),
                ),
              ),

              // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能

              SliverFixedExtentList(
                  delegate:
                      SliverChildBuilderDelegate(_buildListItem, childCount: 1),
                  itemExtent: 490.0),

              const SliverPadding(
                padding: EdgeInsets.all(5),
              ),

              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white, // 底色
                      border: Border.all(
                        color: Color(0xffffffff), //边框颜色
                        width: 0, //边框宽度
                      ), // 边色与边宽度
                      // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                      borderRadius: const BorderRadius.only(
                          topRight: Radius.circular(10),
                          topLeft: Radius.circular(10)), //单独加某一边圆角
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xfff0f0f0), //阴影颜色
                          blurRadius: 0, //阴影范围
                          spreadRadius: 0, //阴影浓度
                        ),
                      ]),
                  height: dic["memberType"] == "CareerPartner" &&
                          _partnerDetailsController.clerkList.length > 0
                      ? 50
                      : 0,
                  // color: Colors.white,
                  child: ListTitleHeader(
                    title: "旗下合伙人概况",
                    subTitle: "查看更多",
                    rightCpnHidden: false,
                    tapAction: () {
                      Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,
                          parameters: {
                            "memberType": "SharesPartner",
                            "merchantCode": dic["merchantCode"] as String,
                            "userId": partnerModel.userId.toString()
                          });
                    },
                  ),
                ),
              ),
              // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
              if (dic["memberType"] == "CareerPartner")
                SliverFixedExtentList(
                    delegate: SliverChildBuilderDelegate(
                        _buildListItemSharesPartner,
                        childCount: dic["memberType"] == "SharesPartner"
                            ? 0
                            : dic["memberType"] == "CareerPartner" &&
                                    _partnerDetailsController.clerkList.length >
                                        3
                                ? 3
                                : _partnerDetailsController.clerkList.length),
                    itemExtent: 180.0)
              else
                SliverFixedExtentList(
                    delegate: SliverChildBuilderDelegate(
                        _buildListItemSharesPartner,
                        childCount: 0),
                    itemExtent: 0.0),

              if (dic["memberType"] == "CareerPartner" &&
                  _partnerDetailsController.clerkList.length > 0 &&
                  _partnerDetailsController.customerClerkList.length > 0)
                SliverPadding(
                  padding: EdgeInsets.all(5),
                )
              else
                SliverPadding(padding: EdgeInsets.all(0)),

              // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.white,
                      // 底色
                      border: Border.all(
                        color: Color(0xffffffff), //边框颜色
                        width: 0, //边框宽度
                      ),
                      // 边色与边宽度
                      // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                      borderRadius: BorderRadius.only(
                          topRight: Radius.circular(10),
                          topLeft: Radius.circular(10)),
                      //单独加某一边圆角
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xfff0f0f0), //阴影颜色
                          blurRadius: 0, //阴影范围
                          spreadRadius: 0, //阴影浓度
                        ),
                      ]),
                  height: _partnerDetailsController.customerClerkList.length > 0
                      ? 50
                      : 0,
                  // color: Colors.white,
                  child: ListTitleHeader(
                      title: "客户概况",
                      subTitle: "查看更多",
                      rightCpnHidden: false,
                      tapAction: () {
                        Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,
                            parameters: {
                              "memberType": "Customerclerk",
                              "merchantCode": dic["merchantCode"] as String,
                              "userId": partnerModel.userId.toString()
                            });
                      }),
                ),
              ),
              // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
              SliverFixedExtentList(
                  delegate: SliverChildBuilderDelegate(_buildListItemCustomer,
                      childCount:
                          _partnerDetailsController.customerClerkList.length > 3
                              ? 3
                              : _partnerDetailsController
                                  .customerClerkList.length),
                  itemExtent: 180.0),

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
        )
        // ;})
        ,

        Obx(() {
          return Container(
            color: Colors.white,
            height: 300,
            child: ChartDataPage(
              buttonTitle: ["本月新增", "创造收益"],
              memberModel: (dic["memberType"] == "CareerPartner")
                  ? _partnerDetailsController.careerPtnData.value
                  : _partnerDetailsController.sharesPtnData.value,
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
          Get.toNamed<dynamic>(
            CustomerDataPageKeys.customerDetails,
          );
        },
        child: MemberCell(
          cell_index: index,
          itemModel: _partnerDetailsController.customerClerkList[index],
          memberType: MemberType.CustomerClerk,
          borderRadius: 0,
        ));
  }

//  列表项1
  Widget _buildListItemSharesPartner(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,
            parameters: {"memberType": "SharesPartner"});
      },
      child: MemberCell(
        cell_index: index,
        itemModel: _partnerDetailsController.clerkList[index],
        memberType: MemberType.SharesPartner,
        borderRadius: 0,
      ),
    );
  }

  List<Widget> layoutItem(
      BuildContext context, int index, String title, String subStr) {
    // var testList = List<Widget>();
    List<Widget> widgetList = [];
    for (int i = 0; i < widgetTitleList.length; i++) {
      Widget c = Container(
        color: Colors.white,
        width: i == 0
            ? (MediaQuery.of(context).size.width - 24)
            : (MediaQuery.of(context).size.width - 24) / 2,
        height: i == 0 ? 70 : 60,
        padding: EdgeInsets.only(top: i == 0 ? 15 : 0),
        child: Column(
          children: [
            Container(
              color: Colors.white,
              height: 30,
              alignment: Alignment.center,
              child: DSText(
                  data: (i == 1 && dic["memberType"] == "SharesPartner")
                      ? "拥有客户"
                      : (i == 2 && dic["memberType"] == "SharesPartner")
                      ? "新增客户"
                      : widgetTitleList[i],
                  maxLines: 1,
                  style: TextStyle(
                      color: Color(0xff27292B), fontSize: i == 0 ? 15 : 13),
                  textAlign: TextAlign.left),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              color: Colors.white,
              width: (MediaQuery.of(context).size.width - 24) / 2,
              height: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Obx(() {
                    return DSText(
                        data: i == 0
                            ? (dic["memberType"] == "CareerPartner"
                                ? (_partnerDetailsController.careerPtnData != null &&
                                        _partnerDetailsController.careerPtnData.value !=
                                            null &&
                                        _partnerDetailsController.careerPtnData.value.sumIncome !=
                                            null
                                    ? ((_partnerDetailsController.careerPtnData.value.sumIncome as int) / 100)
                                        .toString()
                                    : "0")
                                : (_partnerDetailsController.sharesPtnData != null &&
                                        _partnerDetailsController.sharesPtnData.value !=
                                            null &&
                                        _partnerDetailsController.sharesPtnData
                                                .value.sumIncome !=
                                            null
                                    ? ((_partnerDetailsController.sharesPtnData.value.sumIncome as int) / 100)
                                        .toString()
                                    : "0"))
                            :
                        i == 1
                            ? (dic["memberType"] == "CareerPartner"
                            ? (_partnerDetailsController.careerPtnData != null &&
                            _partnerDetailsController.careerPtnData.value !=
                                null &&
                            _partnerDetailsController.careerPtnData.value.sumSharenum !=
                                null
                            ? _partnerDetailsController.careerPtnData.value.sumSharenum
                            .toString()
                            : "0")
                            : (_partnerDetailsController.sharesPtnData != null &&
                            _partnerDetailsController.sharesPtnData.value !=
                                null &&
                            _partnerDetailsController.sharesPtnData
                                .value.sumCustomercount !=
                                null
                            ? _partnerDetailsController.sharesPtnData.value.sumCustomercount
                            .toString()
                            : "0"))
                            :
                        i == 2
                            ? (dic["memberType"] == "CareerPartner"
                            ? (_partnerDetailsController.careerPtnData != null &&
                            _partnerDetailsController.careerPtnData.value !=
                                null &&
                            _partnerDetailsController.careerPtnData.value.todaySharenum !=
                                null
                            ? _partnerDetailsController.careerPtnData.value.todaySharenum
                            .toString()
                            : "0")
                            : (_partnerDetailsController.sharesPtnData != null &&
                            _partnerDetailsController.sharesPtnData.value !=
                                null &&
                            _partnerDetailsController.sharesPtnData
                                .value.todayCustomercount !=
                                null
                            ? _partnerDetailsController.sharesPtnData.value.todayCustomercount
                            .toString()
                            : "0"))
                            :
                        i == 3
                            ? (dic["memberType"] == "CareerPartner"
                            ? (_partnerDetailsController.careerPtnData != null &&
                            _partnerDetailsController.careerPtnData.value !=
                                null &&
                            _partnerDetailsController.careerPtnData.value.productandmerchantSharenum !=
                                null
                            ? _partnerDetailsController.careerPtnData.value.productandmerchantSharenum
                            .toString()
                            : "0")
                            : (_partnerDetailsController.sharesPtnData != null &&
                            _partnerDetailsController.sharesPtnData.value !=
                                null &&
                            _partnerDetailsController.sharesPtnData
                                .value.productandmerchantSharenum !=
                                null
                            ? _partnerDetailsController.sharesPtnData.value.productandmerchantSharenum
                            .toString()
                            : "0"))
                            :
                        i == 4
                            ? (dic["memberType"] == "CareerPartner"
                            ? (_partnerDetailsController.careerPtnData != null &&
                            _partnerDetailsController.careerPtnData.value !=
                                null &&
                            _partnerDetailsController.careerPtnData.value.liveSharenum !=
                                null
                            ? _partnerDetailsController.careerPtnData.value.liveSharenum
                            .toString()
                            : "0")
                            : (_partnerDetailsController.sharesPtnData != null &&
                            _partnerDetailsController.sharesPtnData.value !=
                                null &&
                            _partnerDetailsController.sharesPtnData
                                .value.liveSharenum !=
                                null
                            ? _partnerDetailsController.sharesPtnData.value.liveSharenum
                            .toString()
                            : "0"))
                            : "0"
                        ,
                        maxLines: 1,
                        style: TextStyle(
                            color: i == 0 ? Color(0xff2E6DFF) : Color(0xff27292B),
                            fontSize: i == 0 ? 18 : 15),
                        textAlign: TextAlign.left);
                  }),
                  DSText(
                      data: i == 0
                          ? "元"
                          : i < 3
                              ? "人"
                              : "次",
                      maxLines: 1,
                      style: TextStyle(
                          color: i == 0 ? Color(0xff2E6DFF) : Color(0xffABB1B8),
                          fontSize: i == 0 ? 14 : 12),
                      textAlign: TextAlign.left)
                ],
              ),
            ),
          ],
        ),
      );
      widgetList.add(c);
    }
    return widgetList;
  }
}
