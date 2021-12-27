import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/pages/goods_analysis_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/chart_data_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/customer_record_title_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/record_list_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/pages/member_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';

export 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';

///
@GetXRouteGetPage(name: CustomerDataPageKeys.customerDetailsRecord)
class CustomerDetailsRecordPage extends GetView<dynamic> {
  /// 设置控制器
  // final _settingController = Get.find<SettingController>();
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

  ///
  var widgetTitleList = ['总订单量', '总销售金额', '分享数', '总访问量'];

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
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: const DSNavBar(
          title: Text("记录详情",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
                  ))),
      body: Container(
        padding: EdgeInsets.only(top: 10, left: 12, right: 12),
        child: CustomScrollView(
          slivers: <Widget>[
            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  return CustomerRecordTitleView();
                }, childCount: 1),
                itemExtent: 40.0),
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(
                    _buildListItemCustomerRecord,
                    childCount: 13),
                itemExtent: 52.0),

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

  // // 列表项
  // Widget _buildListItem(BuildContext context, int index){
  //   return Column(
  //     children: [
  //       Wrap(
  //         children: layoutItem(context, index, "title", "subStr"),
  //       ),
  //       Container(color: Colors.white,height: 300,
  //         child: ChartDataPage(buttonTitle: ["访客率","每日收益"],),
  //       ),
  //     ],
  //   );
  // }

  // 列表项
  Widget _buildListItemCustomerRecord(BuildContext context, int index) {
    return CustomerRecordCell(
        type: "wsvfgew",
        title: "超级好吃燕窝分享 好吃出好吃好吃超级好吃燕窝分享 好吃出好吃好吃",
        orderCount: "12",
        amount: "234",
        shareCount: "5458");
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text((6 - i).toString(),
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff2E6DFF), fontSize: 18),
                    textAlign: TextAlign.left),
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
