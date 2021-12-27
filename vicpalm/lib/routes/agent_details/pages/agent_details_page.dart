import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/bindings/agent_details_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/controller/agent_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/pages/goods_analysis_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/pages/goods_analysis_title_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/chart_data_page.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/agent_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/member_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/pages/member_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/agent_details/bindings/agent_details_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/agent_details/constants/page_keys.dart';

///
@GetXRouteGetPage(
    name: AgentDetailsPageKeys.agentDetails, binding: AgentDetailsPageBinding)
class AgentDetailsPage extends GetView<dynamic> {
  /// 设置控制器
  final _agentDetailsController = Get.find<AgentDetailsController>();

  ///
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
  AgentListModelList agentModel = Get.arguments as AgentListModelList;

  ///
  var widgetTitleList = ['总订单量', '总销售金额', '带来收益', '总访问量'];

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
    _agentDetailsController.getAgentDetailsAction(
        merchantCode: agentModel.slaveMerchant.toString(),
        userId: agentModel.userId.toString());
    // _agentDetailsController.getAgentDetailsAction(merchantCode: "664726589724102245",userId: "19720");
    _agentDetailsController.getAgentEventListAction(
        merchantCode: agentModel.slaveMerchant.toString(),
        merchant_type: "store",
        code_type: "event",
        limit: "20",
        index: "1",
        orderValue: "amount");
    // _agentDetailsController.getAgentEventListAction(merchantCode: "664726589724102245",merchant_type: "store",code_type: "event",limit: "20",index: "1",orderValue: "amount");
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("代理商概况",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Container(
        padding: EdgeInsets.only(top: 10, left: 12, right: 12),
        child: CustomScrollView(
          slivers: <Widget>[
            // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
            SliverToBoxAdapter(
              child: Container(
                height: 88,
                // color: Colors.green,
                child: MemberDetailsHeader(
                  memberType: MemberType.Agent,
                  memberModel: agentModel,
                ),
              ),
            ),

            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            SliverFixedExtentList(
                delegate:
                    SliverChildBuilderDelegate(_buildListItem, childCount: 1),
                itemExtent: 420.0),

            SliverPadding(
              padding: EdgeInsets.all(5),
            ),

            ///商品分析列表sectionHeader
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
                height: 50,
                // color: Colors.white,
                child: ListTitleHeader(
                    title: "商品分析",
                    subTitle: "查看更多",
                    rightCpnHidden: false,
                    tapAction: () {
                      Get.toNamed<dynamic>(
                          AgentDetailsPageKeys.agentGoodsAnalysisListPage);
                    }),
              ),
            ),
            //
            ///商品分析列表标题栏
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  return GoodsAnalysisTitleView();
                }, childCount: 1),
                itemExtent: 40.0),

            ///商品分析列表
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(
                    _buildListItemGoodsAnalysis,
                    childCount: 3),
                itemExtent: 60.0),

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
    );
  }

  // 列表项
  Widget _buildListItem(BuildContext context, int index) {
    return Column(
      children: [
        Wrap(
          children: layoutItem(context, index, "title", "subStr"),
        ),
        Obx(() {
          return Container(
            color: Colors.white,
            height: 300,
            child: ChartDataPage(
              buttonTitle: ["访客率", "每日收益"],
              memberModel: _agentDetailsController.agentDetailsData.value,
            ),
          );
        }),
      ],
    );
  }

  // 列表项
  Widget _buildListItemGoodsAnalysis(BuildContext context, int index) {
    return GoodsAnalysisCell(
        image: "wsvfgew",
        title: "超级好吃燕窝分享 好吃出好吃好吃超级好吃燕窝分享 好吃出好吃好吃",
        orderCount: "12",
        amount: "234",
        shareCount: "5458");
    // return  GoodsAnalysisCell<dynamic>("wsvfgew","超级好吃燕窝分享 好吃出好吃好吃超级好吃燕窝分享 好吃出好吃好吃","1","23412","123");
  }

  List<Widget> layoutItem(
      BuildContext context, int index, String title, String subStr) {
    // var testList = List<Widget>();
    List<Widget> widgetList = [];
    for (int i = 0; i < widgetTitleList.length; i++) {
      Widget c = Container(
        color: Colors.white,
        width: (MediaQuery.of(context).size.width - 24) / 2,
        height: 60,
        padding: EdgeInsets.only(top: 5),
        child: Column(
          children: [
            Container(
              color: Colors.white,
              height: 30,
              alignment: Alignment.center,
              child: Text(widgetTitleList[i],
                  maxLines: 1,
                  style: TextStyle(color: Color(0xff27292B), fontSize: 13),
                  textAlign: TextAlign.left),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              color: Colors.white,
              width: (MediaQuery.of(context).size.width - 24) / 2,
              height: 20,
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  // Obx(() {
                  //   return
                  Text(
                      agentModel != null
                          ? (i == 0
                              ? (agentModel.orderCount != null
                                  ? agentModel.orderCount.toString()
                                  : "0")
                              : i == 1
                                  ? (agentModel.amount != null
                                      ? ((agentModel.amount as int) / 100)
                                          .toString()
                                      : "0")
                                  : i == 2
                                      ? (agentModel.storeIncome != null
                                          ? agentModel.storeIncome.toString()
                                          : "0")
                                      : i == 3
                                          ? "0"
                                          : "0")
                          : "0",
                      maxLines: 1,
                      style: TextStyle(color: Color(0xff2E6DFF), fontSize: 18),
                      textAlign: TextAlign.left),
                  // }),
                  Text(
                      i == 0
                          ? "个"
                          : i == 1
                              ? "元"
                              : "次",
                      maxLines: 1,
                      style: TextStyle(color: Color(0xff2E6DFF), fontSize: 12),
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
    // return [Container(
    //   width: (MediaQuery.of(context).size.width-24)/2,
    //   height: 50,
    //   padding: EdgeInsets.only(top: 10),
    //   child: Column(children: [
    //     Text(
    //         data: title,
    //         maxLines: 1,
    //         style: TextStyle(color: Color(0xff858C96), fontSize: 13),
    //         textAlign: TextAlign.left),
    //     SizedBox(height: 5,),
    //     Text(
    //         data: subStr,
    //         maxLines: 1,
    //         style: TextStyle(color: Color(0xff27292B), fontSize: 14),
    //         textAlign: TextAlign.left),
    //   ],),
    // ),
    // ];
  }
}
