import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/chart_data_page.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

///
@GetXRouteGetPage(name: CustomerDataPageKeys.customerData)
class CustomerDataPage extends GetView<dynamic> {
  /// 设置控制器
  // final _settingController = Get.find<SettingController>();
  ///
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

  ///
  var widgetTitleList = ['总客户量', '近月客户量', '近七日新增客户', '新增客户总数', '新增收益', '累计访问量'];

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
          title: Text("客户数据",
              style: TextStyle(
                  color: CustomTheme.naviBarTitleColor, //设置字体颜色
                  fontSize: CustomTheme.fontSize18,
                  fontFamily: CustomTheme.fontFamily //设置字体大小ß
              ))),

      body: Container(
        padding: EdgeInsets.only(top: 10,left: 12,right: 12),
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
    delegate: SliverChildBuilderDelegate(_buildListItem, childCount: 1),
    itemExtent: 480.0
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


    );
  }

  // 列表项
  Widget _buildListItem(BuildContext context, int index){
    return Column(
      children: [
        Wrap(
          children: layoutItem(context, index, "title", "subStr"),
        ),
        Container(color: Colors.white,height: 300,
          child: ChartDataPage(buttonTitle: ["下单/支付","首次/复购"],),
        ),
      ],
    );
  }

  // 列表项
  Widget _buildListItemCustomer(BuildContext context, int index){
    return GestureDetector(
        onTap: (){Get.toNamed<dynamic>(CustomerDataPageKeys.customerDetails,);},
        child: MemberCell(cell_index: index,memberType: MemberType.Customer,borderRadius: 0,));
  }


  List<Widget> layoutItem(BuildContext context,int index,String title,String subStr){
    // var testList = List<Widget>();
    List<Widget> widgetList = [];
    for (int i = 0; i < widgetTitleList.length; i++) {
      Widget c = Container(
        color: Colors.white,
        width: (MediaQuery.of(context).size.width-24)/2,
        height: 60,
        padding: EdgeInsets.only(top: 15),
        child: Column(children: [
          DSText(
              data: widgetTitleList[i],
              maxLines: 1,
              style: TextStyle(color: Color(0xff27292B), fontSize: 13),
              textAlign: TextAlign.left),
          SizedBox(height: 5,),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [DSText(
                data: (6-i).toString(),
                maxLines: 1,
                style: TextStyle(color: i<2?Color(0xff2E6DFF):Color(0xffABB1B8), fontSize:index<2?18: 15),
                textAlign: TextAlign.left),
              DSText(
                  data: i==4?"元":"人",
                  maxLines: 1,
                  style: TextStyle(color: i<2?Color(0xff2E6DFF):Color(0xffABB1B8), fontSize: 12),
                  textAlign: TextAlign.left)],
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
    //     DSText(
    //         data: title,
    //         maxLines: 1,
    //         style: TextStyle(color: Color(0xff858C96), fontSize: 13),
    //         textAlign: TextAlign.left),
    //     SizedBox(height: 5,),
    //     DSText(
    //         data: subStr,
    //         maxLines: 1,
    //         style: TextStyle(color: Color(0xff27292B), fontSize: 14),
    //         textAlign: TextAlign.left),
    //   ],),
    // ),
    // ];
  }

}