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
import 'package:weclubbing_design/widgets/text/text.dart';

///
@GetXRouteGetPage(name: CustomerDataPageKeys.customerData,binding: CustomerMemberDataPageBinding)
class CustomerDataPage extends GetView<dynamic> {

  /// 设置控制器
  final _customerMemberDataController = Get.find<CustomerMemberDataController>();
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

  void getDataFromService() {

_customerMemberDataController.getCustomerChartDataAction("664726589724102245", "merchant");


    //获取商家客户列表
    _customerMemberDataController.getCustomerMerchantListModel(
          "664726589724102245", "desc", "amount", "1", "20");



  }

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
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
        padding: EdgeInsets.only(top: 10,left: 12,right: 12),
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
    delegate: SliverChildBuilderDelegate(_buildListItem, childCount: 1),
    itemExtent: 480.0
    ),

          SliverPadding(
            padding: EdgeInsets.all(5),
          ),

          // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
      Obx((){return SliverToBoxAdapter(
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
          height: _customerMemberDataController.customerMerchantList.length>0?50:0,
          // color: Colors.white,
          child: ListTitleHeader(title: "客户概况",subTitle: "查看更多",rightCpnHidden: false,tapAction: (){

            Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,parameters:{"memberType":"CustomerMerchant"});

          }),
        ),
      );}),
          // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
      Obx((){return
        SliverFixedExtentList(
            delegate: SliverChildBuilderDelegate(_buildListItemCustomer, childCount: _customerMemberDataController.customerMerchantList.length>3?3:_customerMemberDataController.customerMerchantList.length),
            itemExtent: 180.0
        );}),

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
        Obx((){return
          Container(color: Colors.white,height: 300,
            child: ChartDataPage(buttonTitle: ["下单/支付","首次/复购"],memberModel: _customerMemberDataController.customerChartDataEntity.value,),
          );
        })
        ,
      ],
    );
  }

  // 列表项
  Widget _buildListItemCustomer(BuildContext context, int index){
    return GestureDetector(
        onTap: (){Get.toNamed<dynamic>(CustomerDataPageKeys.customerDetails,arguments:_customerMemberDataController.customerMerchantList[index] );},
        child: MemberCell(cell_index: index,itemModel: _customerMemberDataController.customerMerchantList[index],memberType: MemberType.CustomerMerchant,borderRadius: 0,));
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

  }

}