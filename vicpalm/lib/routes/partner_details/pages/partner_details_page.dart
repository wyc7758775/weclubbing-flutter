import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/chart_data_page.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/partner_details/pages/member_details_header.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/text/text.dart';



///
@GetXRouteGetPage(name: PartnerDetailsPageKeys.partnerDetails)
class PartnerDetailsPage extends GetView<dynamic> {

  Map<String, dynamic> dic = Get.parameters;

  PartnerDetailsPage(
      {Key? key}) : super(key: key);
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

  /// 构建渲染
  @override
  Widget build(BuildContext context) {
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
        padding: EdgeInsets.only(top: 10,left: 12,right: 12),
        child: CustomScrollView(
          slivers: <Widget>[
            // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
            SliverToBoxAdapter(
              child: Container(
              height: 88,
              // color: Colors.green,
              child: MemberDetailsHeader(memberType: dic["memberType"] == "CareerPartner"?MemberType.CareerPartner:MemberType.SharesPartner,),
            ),
            ),

            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(_buildListItem, childCount: 1),
                itemExtent: 490.0
            ),

            const SliverPadding(
              padding: EdgeInsets.all(5),
            ),

            SliverToBoxAdapter(
      child: Container(
        decoration: BoxDecoration(
            color:Colors.white , // 底色
            border: Border.all(
              color: Color(0xffffffff), //边框颜色
              width: 0, //边框宽度
            ), // 边色与边宽度
            // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
            borderRadius: const BorderRadius.only(
                topRight: Radius.circular(10),
                topLeft: Radius.circular(10)) ,//单独加某一边圆角
            boxShadow: const [BoxShadow(
              color: Color(0xfff0f0f0), //阴影颜色
              blurRadius: 0, //阴影范围
              spreadRadius: 0, //阴影浓度
            ),
            ]
        ),
        height: dic["memberType"] == "CareerPartner"?50:0,
        // color: Colors.white,
        child: ListTitleHeader(title: "旗下合伙人概况",subTitle: "查看更多",rightCpnHidden: false,tapAction: (){

          Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,parameters:{"memberType":"CareerPartner"});

        },),
      ),
    ),
            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            if (dic["memberType"] == "CareerPartner")  SliverFixedExtentList(
    delegate: SliverChildBuilderDelegate(_buildListItemSharesPartner, childCount: 3),
    itemExtent: 180.0
    ) else SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(_buildListItemSharesPartner, childCount: 0),
                itemExtent: 0.0
            ),

    if (dic["memberType"] == "CareerPartner") SliverPadding(
    padding: EdgeInsets.all(5),
    ) else SliverPadding(
    padding: EdgeInsets.all(0)),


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
                height: 120,
                color: Colors.green,
                child: Text('FotterView',style: TextStyle(color: Colors.red,fontSize: 20),),
              ),
            ),

          ],
        ),
      ),


      // Column(
      //   children: [
      //     Expanded(
      //         child: ListView.separated(
      //             padding: const EdgeInsets.only(top: 10),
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
      //               return index == 8
      //                   ? Padding(
      //                 padding: const EdgeInsets.only(left: 12.0, right: 12.0),
      //                 child: Container(
      //                   // margin: EdgeInsets.only(top: 50),
      //                   // width: MediaQuery.of(context).size.width - 100,
      //                   height: 40,
      //                   child: ElevatedButton(
      //                       onPressed: () =>
      //                           Navigator.pop(context, "我是返回值"),
      //
      //                       style: ButtonStyle(
      //                         backgroundColor: MaterialStateProperty.all(
      //                             Colors.blue), //背景颜色
      //                         foregroundColor: MaterialStateProperty.all(
      //                             Colors.black), //字体颜色
      //                         overlayColor: MaterialStateProperty.all(
      //                             const Color(0xffffffff)), // 高亮色
      //                         shadowColor: MaterialStateProperty.all(
      //                             const Color(0xffffffff)), //阴影颜色
      //                         elevation:
      //                         MaterialStateProperty.all(0), //阴影值
      //                         textStyle: MaterialStateProperty.all(
      //                             const TextStyle(fontSize: 12)), //字体
      //                         side: MaterialStateProperty.all(const BorderSide(
      //                             width: 1,
      //                             color: Color(0xffCAD0DB))), //边框
      //                         shape: MaterialStateProperty.all(
      //                             const StadiumBorder(
      //                                 side: BorderSide(
      //                                   //设置 界面效果
      //                                   style: BorderStyle.solid,
      //                                   color: Color(0xffFF7F24),
      //                                 ))), //圆角弧度
      //                       ),
      //                       child: Text(list[index],
      //                           style: const TextStyle(
      //                               color: Colors.white, fontSize: 14.0))
      //                   ),
      //                 ),
      //               )
      //                   : InkWell(
      //                 onTap: () => tapAction(index, context),
      //
      //                 child: Container(
      //                   color: Colors.white,
      //                   height: 48,
      //                   child: Padding(
      //                     padding:
      //                     const EdgeInsets.only(left: 12, right: 12),
      //                     child: Row(
      //                       mainAxisAlignment:
      //                       MainAxisAlignment.spaceBetween,
      //                       children: [
      //                         Text(list[index].toString(),
      //                             style: const TextStyle(
      //                               color: Colors.black, //设置字体颜色
      //                               fontSize: 14, //设置字体大小
      //                             )),
      //                         const Icon(
      //                           Icons.arrow_forward_ios,
      //                           color: Color(0xffcdcdcd),
      //                           size: 12.0,
      //                           semanticLabel:
      //                           'Text to announce in accessibility modes',
      //                         ),
      //                       ],
      //                     ),
      //                   ),
      //                 ),
      //               );
      //               //Text("${index}");
      //             })),
      //
      //   ],
      // ),
      // ),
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
          child: ChartDataPage(buttonTitle: ["本月新增","创造收益"],),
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

//  列表项1
  Widget _buildListItemSharesPartner(BuildContext context, int index) {
    return GestureDetector(
      onTap: (){Get.toNamed<dynamic>(PartnerDetailsPageKeys.partnerDetails,parameters: {"memberType":"SharesPartner"});},
      child: MemberCell(
        cell_index: index,
        memberType: MemberType.SharesPartner,
        borderRadius: 0,
      ),
    );
  }


  List<Widget> layoutItem(BuildContext context,int index,String title,String subStr){
    // var testList = List<Widget>();
    List<Widget> widgetList = [];
    for (int i = 0; i < widgetTitleList.length; i++) {
      Widget c = Container(
        color: Colors.white,
        width: i==0?(MediaQuery.of(context).size.width-24):(MediaQuery.of(context).size.width-24)/2,
        height: i==0?70:60,
        padding: EdgeInsets.only(top: 15),
        child: Column(children: [
          DSText(
              data: widgetTitleList[i],
              maxLines: 1,
              style: TextStyle(color: Color(0xff27292B), fontSize: i==0?15:13),
              textAlign: TextAlign.left),
          SizedBox(height: 5,),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [DSText(
                data: (6-i).toString(),
                maxLines: 1,
                style: TextStyle(color: i==0?Color(0xff2E6DFF):Color(0xff27292B), fontSize:i==0?18: 15),
                textAlign: TextAlign.left),
              DSText(
                  data: i==0?"元":i<3?"人":"次",
                  maxLines: 1,
                  style: TextStyle(color: i==0?Color(0xff2E6DFF):Color(0xffABB1B8), fontSize: i==0?14:12),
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