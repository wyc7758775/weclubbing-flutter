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
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

///
@GetXRouteGetPage(name: MemberManagerPageKeys.memberListFirst,binding: MemberManagerPageBinding)
class MemberManagerPage extends GetView<dynamic> {

  /// 设置控制器
  final _memberManagerController = Get.find<MemberManagerController>();

  var list = [
    '基本信息',
    '密码修改',
    '支付密码',
    '认证中心',
    '使用手册',
    '隐私政策',
    '清除缓存',
    '版本说明',
    '退出登录'
  ];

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

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
    // _memberManagerController.getClerkListWith("664726589724102245", "desc", "amount", "all", "1", "20","");
    // _memberManagerController.getAgentListModel("664726589724102245", "desc", "amount", "1", "20");
    _memberManagerController.getCustomerMerchantListModel("664726589724102245", "desc", "amount", "1", "20");
    // _memberManagerController.getCustomerClerkListModel("10", "desc", "amount", "1", "20","19720");
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("人员管理",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
              ))),

      body:


      Container(
        padding: EdgeInsets.only(left: 12,right: 12,top: 10),
        child: CustomScrollView(
          slivers: <Widget>[

            // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
            SliverToBoxAdapter(
              child: Container(
                decoration: BoxDecoration(
                    color:Colors.white , // 底色
                    border: Border.all(
                      color: Color(0xffffffff), //边框颜色
                      width: 0, //边框宽度
                    ), // 边色与边宽度
                    // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        topLeft: Radius.circular(10)) ,//单独加某一边圆角
                    boxShadow: const [BoxShadow(
                      color: Color(0xfff0f0f0), //阴影颜色
                      blurRadius: 0, //阴影范围
                      spreadRadius: 0, //阴影浓度
                    ),
                    ]
                ),
                height: 50,
                // color: Colors.white,
                child: ListTitleHeader(title: "合伙人概况",subTitle: "查看更多",rightCpnHidden: false,tapAction: (){

                  Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,parameters:{"memberType":"CareerPartner"});

                },),
              ),
            ),
            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(_buildListItemPartner, childCount: 3),
                itemExtent: 180.0
            ),

            SliverPadding(
              padding: EdgeInsets.all(5),
            ),


            // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
            SliverToBoxAdapter(
              child: Container(
                decoration: BoxDecoration(
                    color:Colors.white , // 底色
                    border: Border.all(
                      color: Color(0xffffffff), //边框颜色
                      width: 0, //边框宽度
                    ), // 边色与边宽度
                    // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        topLeft: Radius.circular(10)) ,//单独加某一边圆角
                    boxShadow: const [BoxShadow(
                      color: Color(0xfff0f0f0), //阴影颜色
                      blurRadius: 0, //阴影范围
                      spreadRadius: 0, //阴影浓度
                    ),
                    ]
                ),
                height: 50,
                // color: Colors.white,
                child: ListTitleHeader(title: "代理商概况",subTitle: "查看更多",rightCpnHidden: false,tapAction: (){

                  Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,parameters:{"memberType":"Agent"});

    }),
              ),
            ),
            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(_buildListItemAgent, childCount: 3),
                itemExtent: 130.0
            ),


            SliverPadding(
              padding: EdgeInsets.all(5),
            ),

            // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
            SliverToBoxAdapter(
              child: Container(
                decoration: BoxDecoration(
                    color:Colors.white , // 底色
                    border: Border.all(
                      color: Color(0xffffffff), //边框颜色
                      width: 0, //边框宽度
                    ), // 边色与边宽度
                    // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                    borderRadius: BorderRadius.only(
                        topRight: Radius.circular(10),
                        topLeft: Radius.circular(10)) ,//单独加某一边圆角
                    boxShadow: const [BoxShadow(
                      color: Color(0xfff0f0f0), //阴影颜色
                      blurRadius: 0, //阴影范围
                      spreadRadius: 0, //阴影浓度
                    ),
                    ]
                ),
                height: 50,
                // color: Colors.white,
                child: ListTitleHeader(title: "客户概况",subTitle: "查看更多",rightCpnHidden: false,tapAction: (){

                  Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,parameters:{"memberType":"Customer"});

                }),
              ),
            ),
            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(_buildListItemCustomer, childCount: 3),
                itemExtent: 180.0
            ),

            SliverToBoxAdapter(
              child: Container(
                height: 30,
                // color: Colors.green,
                child: Text('',style: TextStyle(color: Colors.red,fontSize: 20),),
              ),
            ),

          ],
        ),
      ),


      // Column(
      //   children: [
      //     Expanded(
      //         child: ListView.separated(
      //             padding: const EdgeInsets.only(top: 10,left: 12,right: 12),
      //             itemCount: list.length,
      //             separatorBuilder: (context, index) {
      //               return Container(
      //                 color: const Color(0xfff5f5f5),
      //                 height:10,
      //               );
      //             },
      //             itemBuilder: (context, index) {
      //               /*加载到底部时且集合数量小于100的话，获取更多数据*/
      //               if (index == list.length - 1 && list.length < 100) {
      //                 _getMoreData(index);
      //               }
      //
      //               return MemberCell(cell_index: index,memberType: MemberType.Customer,);
      //               //Text("${index}");
      //             })),
      //
      //   ],
      // ),


      // ),
    );
  }

  // 列表项1
  Widget _buildListItemMerchant(BuildContext context, int index) {
    return MemberCell(
      cell_index: index,
      memberType: MemberType.Merchant,
      borderRadius: 0,
    );
  }

  // 列表项1
  Widget _buildListItemPartner(BuildContext context, int index) {
    return index<1?GestureDetector(
      onTap: (){Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,parameters: {"memberType":"CareerPartner"});},
      // onTap: (){Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,parameters: {"memberType":"SharesPartner"});},
      child: MemberCell(
        cell_index: index,
        memberType: MemberType.CareerPartner,
        borderRadius: 0,
      ),
    ): GestureDetector(
    onTap: (){Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,parameters: {"memberType":"SharesPartner"});},
    child: MemberCell(
    cell_index: index,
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
      onTap: (){Get.toNamed<dynamic>(AgentDetailsPageKeys.agentDetails);},
      child: MemberCell(
        cell_index: index,
        memberType: MemberType.Agent,
        borderRadius: 0,
      ),
    );
  }

  // 列表项
  Widget _buildListItemCustomer(BuildContext context, int index) {
    return GestureDetector(
      onTap: (){Get.toNamed<dynamic>(CustomerDataPageKeys.customerDetails,);},
      child: MemberCell(
        cell_index: index,
        memberType: MemberType.Customer,
        borderRadius: 0,
      ),
    );
  }
}