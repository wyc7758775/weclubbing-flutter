import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/chart_data_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/customer_record_title_page.dart';
import 'package:com_weclubbing_vicpalm/routes/customer_data_manager/pages/record_list_cell_page.dart';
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
@GetXRouteGetPage(name: CustomerDataPageKeys.customerDetails)
class CustomerDetailsPage extends GetView<dynamic> {
  Map<String, dynamic> dic = Get.parameters;

  CustomerDetailsPage({Key? key}) : super(key: key);

  /// 设置控制器
  // final _settingController = Get.find<SettingController>();
  ///
  var list = [
    '基本信息',
    '密码修改',
    '支付密码',
    '认证中心',

  ];

  ///
  var widgetTitleList = ['浏览商品', '观看直播', '分享商品', '分享名片'];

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
          title: Text("客户概况",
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
                child: MemberDetailsHeader(memberType: MemberType.Customer),
              ),
            ),

            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(
                    _buildListItemSharesPartner,
                    childCount: 1),
                itemExtent: 56*list.length+16*2+28),

            SliverPadding(
              padding: EdgeInsets.all(5),
            ),

            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            SliverFixedExtentList(
                delegate:
                    SliverChildBuilderDelegate(_buildListItem, childCount: 1),
                itemExtent: 300.0),

            const SliverPadding(
              padding: EdgeInsets.all(5),
            ),

            // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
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
                    title: "客户使用记录",
                    subTitle: "查看更多",
                    rightCpnHidden: true,
                    tapAction: () {
                      Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList,
                          parameters: {"memberType": "Customer"});
                    }),
              ),
            ),
            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            SliverFixedExtentList(
                delegate:
                    SliverChildBuilderDelegate(_buildListItem2, childCount: 1),
                itemExtent: 130.0),

            const SliverPadding(
              padding: EdgeInsets.all(5),
            ),

            // 如果不是Sliver家族的Widget，需要使用SliverToBoxAdapter做层包裹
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
                    title: "记录",
                    subTitle: "查看更多",
                    rightCpnHidden: false,
                    tapAction: () {
                      Get.toNamed<dynamic>(CustomerDataPageKeys.customerDetailsRecord);
                    }),
              ),
            ),
            // 当列表项高度固定时，使用 SliverFixedExtendList 比 SliverList 具有更高的性能
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate((context,index){
                  return CustomerRecordTitleView();
                }, childCount: 1),
                itemExtent: 40.0
            ),
            SliverFixedExtentList(
                delegate: SliverChildBuilderDelegate(_buildListItemCustomerRecord,
                    childCount: 13),
                itemExtent: 52.0),

            SliverToBoxAdapter(
              child: Container(
                height: 50,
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
  Widget _buildListItem(BuildContext context, int index) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          height: 300,
          child: ChartDataPage(
            buttonTitle: ["购买力", "分享力"],
          ),
        ),
      ],
    );
  }

  // 列表项
  Widget _buildListItem2(BuildContext context, int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white, // 底色
        borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
      ),
      child: Wrap(
        children: layoutItem(context, index, "title", "subStr"),
      ),
    );
  }

  // 列表项
  Widget _buildListItemCustomerRecord(BuildContext context, int index) {
    return CustomerRecordCell(type: "wsvfgew", title: "超级好吃燕窝分享 好吃出好吃好吃超级好吃燕窝分享 好吃出好吃好吃", orderCount: "12", amount: "234", shareCount: "5458");

  }

//  列表项1
  Widget _buildListItemSharesPartner(BuildContext context, int index) {
    return Container(
      padding: const EdgeInsets.only(left: 12, right: 12, top: 12, bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white, // 底色
        borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DSText(
              data: "客户来源层级：共2层",
              maxLines: 1,
              style: TextStyle(color: Color(0xff27292B), fontSize: 14),
              textAlign: TextAlign.left),
          SizedBox(
            height: 10,
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                alignment: Alignment.topLeft,
                color: Colors.white,
                height: 20,
                width: 46,
                child: DSText(
                    data: "溯源",
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff27292B), fontSize: 14),
                    textAlign: TextAlign.left),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: layoutSourceItem(),
              )
            ],
          )
        ],
      ),
    );
  }

  List<Widget> layoutItem(
      BuildContext context, int index, String title, String subStr) {
    // var testList = List<Widget>();
    List<Widget> widgetList = [];
    for (int i = 0; i < widgetTitleList.length; i++) {
      Widget c = Container(
        decoration: const BoxDecoration(
          color: Colors.white, // 底色
          borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12)), //单独加某一边圆角
        ),
        // color: Colors.white,
        width: (MediaQuery.of(context).size.width - 24) / 2,
        height: 64,
        padding: EdgeInsets.only(top: 10),
        child: Column(
          children: [
            DSText(
                data: widgetTitleList[i],
                maxLines: 1,
                style: TextStyle(color: Color(0xff858C96), fontSize: 13),
                textAlign: TextAlign.left),
            SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                DSText(
                    data: (6 - i).toString(),
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff27292B), fontSize: 15),
                    textAlign: TextAlign.left),
                DSText(
                    data: "次",
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff27292B), fontSize: 12),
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

  List<Widget> layoutSourceItem() {

    List<Widget> wlist = [];
    for (int i=0;i<list.length;i++){
      var w = Container(
        color: Colors.white,
        height: 56,
        width: 200,
        child: Row(
          children: [
            Column(
              children: [
                Stack(children: [
                  Positioned(child: Opacity(opacity:(i==list.length-1)?0.1:0 ,child: Container(decoration: BoxDecoration(
                    color: Color(0xff2E6DFF), // 底色BorderRadius.circular(10)
                    borderRadius: BorderRadius.circular(10), //单独加某一边圆角
                  ),width: 20,height: 20,))),
                  Positioned(left: 4,top: 4,child: Opacity(opacity: (i==list.length-1)?1:0,
                    child: Container(width: 12,height: 12,decoration: BoxDecoration(
                      color:Color(0xff2E6DFF), // 底色BorderRadius.circular(10)
                      borderRadius: BorderRadius.circular(6), //单独加某一边圆角
                    ),),
                  )),
                  Positioned(left: 6,top: 6,child: Opacity(opacity: (i==list.length-1)?0:1,
                    child: Container(width: 8,height: 8,decoration: BoxDecoration(
                      color:Color(0xffDADEE2), // 底色BorderRadius.circular(10)
                      borderRadius: BorderRadius.circular(4), //单独加某一边圆角
                    ), ),
                  ))]),
                Opacity(opacity: (i==list.length-1)?0:1,child: Container(width: 1,height: 36,color: Color(0xffF1F2F5),)),
              ],
            ),
            SizedBox(width: 10,)
            ,Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [Row(
                children: [
                  Container(
                      constraints: BoxConstraints(
                        maxWidth: 60,
                      ),
                      child: const DSText(
                          data: "天天咖啡",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          style: TextStyle(
                              color: Color(0xff27292B), fontSize: 14),
                          textAlign: TextAlign.left)),
                  SizedBox(width: 8,),
                  Container(
                      decoration: BoxDecoration(
                        color:Color(0xff2E6DFF), //memberType == MemberType.CareerPartner? Color(0xff2E6DFF): Color(0xff5ABDFF), // 底色
                        // 边色与边宽度
                        borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                      ),
                      alignment: Alignment.center,
                      width: 72,//memberType==MemberType.Customer?0:72,
                      height: 20,//memberType==MemberType.Customer?0:20,
                      child: DSText(
                          data: "事业合伙人",//memberType == MemberType.CareerPartner ? "事业合伙人" : "共享合伙人",
                          style: TextStyle(color: Colors.white, fontSize: 12),
                          textAlign: TextAlign.center))],
              ),
                SizedBox(height: 4,),
                DSText(
                    data: "直播分享",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(
                        color: Color(0xffABB1B8), fontSize: 11),
                    textAlign: TextAlign.left)],
            )],
        ),
      );
      wlist.add(w);
    }
    return wlist;
  }
}
