import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/bindings/member_manager_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/controller/member_manager_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

///
@GetXRouteGetPage(
    name: MemberManagerPageKeys.memberListFirst,
    binding: MemberManagerPageBinding)
class MemberManagerPage extends GetView<dynamic> {
  /// 设置控制器
  final _memberManagerController = Get.find<MemberManagerController>();

  ///当前切换的身份
  final memberType = MemberType.Merchant;

  // var list = [
  //   '基本信息',
  //   '密码修改',
  //   '支付密码',
  //   '认证中心',
  //   '使用手册',
  //   '隐私政策',
  //   '清除缓存',
  //   '版本说明',
  //   '退出登录'
  // ];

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

    //获取和合伙人列表
    _memberManagerController.getClerkListWithAll(
        merchantCode: "664726589724102245", orderBy: "desc", orderValue: "amount", role:"all", index: 1, limit: 10);//parentUserId事业合伙人userId

    //获取代理商列表
    if (memberType==MemberType.Merchant) {
      _memberManagerController.getAgentListModel(
          "664726589724102245", "desc", "amount", 1, 10);
    }

    //获取商家客户列表
    if (memberType==MemberType.Merchant){
      _memberManagerController.getCustomerMerchantListModel(
          "664726589724102245", "desc", "amount", "1", "20");
    }
    //获取合伙人客户列表
    if (memberType==MemberType.CareerPartner||memberType==MemberType.SharesPartner){
      _memberManagerController.getCustomerClerkListModel(
          "10", "desc", "amount", "1", "20", "19720");
    }

  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    getDataFromService();
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("人员管理",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),

      body: Container(
        padding: EdgeInsets.only(left: 12, right: 12, top: 10),
        child: EasyRefresh(
          onRefresh: () async {
            getDataFromService();
          },
          child: CustomScrollView(
            slivers: <Widget>[
              Obx(() {
                return SliverToBoxAdapter(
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
                    height:
                        _memberManagerController.clerkList.length > 0 ? 50 : 0,
                    // color: Colors.white,
                    child: ListTitleHeader(
                      title: "合伙人概况",
                      subTitle: "查看更多",
                      rightCpnHidden: false,
                      tapAction: () {
                        Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,
                            parameters: {"memberType": "Partner"});
                      },
                    ),
                  ),
                );
              }),
              Obx(() {
                return SliverFixedExtentList(
                    delegate: SliverChildBuilderDelegate(_buildListItemPartner,
                        childCount:
                            _memberManagerController.clerkList.length > 3
                                ? 3
                                : _memberManagerController.clerkList.length),
                    itemExtent: 180.0);
              }),
              Obx(() {
                return SliverPadding(
                  padding: EdgeInsets.all(
                      _memberManagerController.clerkList.length > 0 &&
                              _memberManagerController.agentList.length > 0
                          ? 5
                          : 0),
                );
              }),
              Obx(() {
                return
//   _memberManagerController.agentList.length >0?Container(width: 0,height: 0,):
                    SliverToBoxAdapter(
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
                    height:
                        _memberManagerController.agentList.length > 0 ? 50 : 0,
                    // color: Colors.white,
                    child: ListTitleHeader(
                        title: "代理商概况",
                        subTitle: "查看更多",
                        rightCpnHidden: false,
                        tapAction: () {
                          Get.toNamed<dynamic>(
                              ViewMoreListPageKeys.viewMoreList,
                              parameters: {"memberType": "Agent"});
                        }),
                  ),
                );
              }),
              Obx(() {
                return SliverFixedExtentList(
                    delegate: SliverChildBuilderDelegate(_buildListItemAgent,
                        childCount:
                            _memberManagerController.agentList.length > 3
                                ? 3
                                : _memberManagerController.agentList.length),
                    itemExtent: 130.0);
              }),
              Obx(() {
                return SliverPadding(
                  padding: EdgeInsets.all(
                      _memberManagerController.customerMerchantList.length > 0
                          ? 5
                          : 0),
                );
              }),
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
                    height:
                    (_memberManagerController.customerMerchantList.length > 0||_memberManagerController.customerClerkList.length > 0)
                            ? 50
                            : 0,
                    // color: Colors.white,
                    child: ListTitleHeader(
                        title: "客户概况",
                        subTitle: "查看更多",
                        rightCpnHidden: false,
                        tapAction: () {
                          Get.toNamed<dynamic>(
                              ViewMoreListPageKeys.viewMoreList,
                              parameters: {"memberType": memberType==MemberType.Merchant?"CustomerMerchant":"CustomerClerk"});
                        }),
                  ),
                );
              }),
              Obx(() {
                return SliverFixedExtentList(
                    delegate: SliverChildBuilderDelegate(_buildListItemCustomer,
                        childCount: (_memberManagerController.customerMerchantList.length > 3||_memberManagerController.customerClerkList.length > 3)? 3
                            : (memberType==MemberType.Merchant?_memberManagerController.customerMerchantList.length:_memberManagerController.customerClerkList.length )),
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

      // ),
    );
  }

  // 列表项1
  Widget _buildListItemMerchant(BuildContext context, int index) {
    return MemberCell(
      cell_index: index,
      itemModel: null,
      memberType: MemberType.Merchant,
      borderRadius: 0,
    );
  }

  // 列表项1
  Widget _buildListItemPartner(BuildContext context, int index) {
    return _memberManagerController.clerkList.length > index &&
            _memberManagerController.clerkList[index].role == "1"
        ? GestureDetector(
            onTap: () {
              Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,
                  parameters: {"memberType": "CareerPartner"},arguments:_memberManagerController.clerkList[index]);
            },
            // onTap: (){Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,parameters: {"memberType":"SharesPartner"});},
            child: MemberCell(
              cell_index: index,
              itemModel: _memberManagerController.clerkList[index],
              memberType: MemberType.CareerPartner,
              borderRadius: 0,
            ),
          )
        : GestureDetector(
            onTap: () {
              Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,
                  parameters: {"memberType": "SharesPartner"},arguments:_memberManagerController.clerkList[index]);
            },
            child: MemberCell(
              cell_index: index,
              itemModel: _memberManagerController.clerkList[index],
              memberType: MemberType.SharesPartner,
              borderRadius: 0,
            ),
          );
  }

  // 列表项1
  // Widget _buildListItemSharesPartner(BuildContext context, int index) {
  //   return GestureDetector(
  //     onTap: (){Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,parameters: {"memberType":"SharesPartner"});},
  //     child: MemberCell(
  //       cell_index: index,
  //       memberType: MemberType.SharesPartner,
  //       borderRadius: 0,
  //     ),
  //   );
  // }

// 列表项
  Widget _buildListItemAgent(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        Get.toNamed<dynamic>(AgentDetailsPageKeys.agentDetails,arguments:_memberManagerController.agentList[index]);
      },
      child: MemberCell(
        cell_index: index,
        itemModel: _memberManagerController.agentList[index],
        memberType: MemberType.Agent,
        borderRadius: 0,
      ),
    );
  }

  // 列表项
  Widget _buildListItemCustomer(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        Get.toNamed<dynamic>(
          CustomerDataPageKeys.customerDetails,
            parameters: {"memberType": memberType==MemberType.Merchant?"CustomerMerchant":"CustomerClerk"},
            arguments:memberType==MemberType.Merchant?_memberManagerController.customerMerchantList[index]:_memberManagerController.customerClerkList[index]
        );
      },
      child: MemberCell(
        cell_index: index,
        itemModel: _memberManagerController.customerMerchantList[index],
        memberType: memberType==MemberType.Merchant?MemberType.CustomerMerchant:MemberType.CustomerClerk,
        borderRadius: 0,
      ),
    );
  }
}
