import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_list_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/list_title_header.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/pages/member_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/pages/subbranch_cell_page.dart';
import 'package:com_weclubbing_vicpalm/routes/view_more_list/constants/page_keys.dart';

import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';


@GetXRouteGetPage(
    name: MemberCardManagerKeys.recordListPage)
class RecordListPage extends StatelessWidget {
  // const RecordListPage({Key? key}) : super(key: key);
  Map<String, dynamic> dic = Get.parameters;
  @override
  Widget build(BuildContext context) {
    return
      Container(
          // decoration: BoxDecoration(
          //   color: Colors.white,
          //   image: DecorationImage(
          //     alignment: Alignment.topCenter,
          //     image: AssetImage('assets/images/bg.png'),
          //     fit: BoxFit.fitWidth,
          //   ),
          // ),

          child:Scaffold(
            backgroundColor: const Color(0xffF5F5F5),
            // backgroundColor: Colors.transparent,
            appBar:
            // AppBar(
            //   elevation: 0,
            //   backgroundColor: Colors.white,
            //   centerTitle: true,
            //   title: Text(
            //     (dic["title"] as String)+"记录",
            //     style: TextStyle(
            //       color: Colors.black,
            //       fontSize: 16,
            //     ),
            //   ),
                 DSNavBar(
                    title: Text((dic["title"] as String)+"记录",
                        style: TextStyle(
                            color: CustomTheme.naviBarTitleColor, //设置字体颜色
                            fontSize: CustomTheme.fontSize18,
                            fontFamily: CustomTheme.fontFamily //设置字体大小ß
                        ))),

            body:
            // Expanded(
            //
            //   child:
            EasyRefresh(
              onRefresh: () async {
                // pageIndex = 1;
                // getDataFromService();
              },
              onLoad: () async {
                // pageIndex = pageIndex + 1;
                // getDataFromService();
              },
              child: CustomScrollView(
                slivers: <Widget>[
                  SliverToBoxAdapter(
                    child: Container(
                      decoration: BoxDecoration(
                          color: Color(0xff2F95FB),
                          // 底色
                          border: Border.all(
                            color: Color(0xffffffff), //边框颜色
                            width: 0, //边框宽度
                          ),

                      ),
                      height: 24,
                      // color: Colors.white,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.arrow_forward_ios,size: 14.0,color: Colors.white,),
                            SizedBox(width: 10,),
                            Text("当您购买商品或参与商家活动即可获得相应的积分",
                                style: TextStyle(
                                    color: Colors.white, //设置字体颜色
                                    fontSize: CustomTheme.fontSize11,
                                    fontFamily: CustomTheme.fontFamily //设置字体大小ß
                                ))
                          ],
                        ),

                      ),
                    ),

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
                                color: Color(0xfff6f6f6), //阴影颜色
                                blurRadius: 0, //阴影范围
                                spreadRadius: 0, //阴影浓度
                              ),
                            ]),
                        height: 36,
                        // color: Colors.white,
                        child: ListTitleHeader(
                          title: "合伙人概况",
                          subTitle: "查看更多",
                          rightCpnHidden: false,
                          tapAction: () {
                            Get.toNamed<dynamic>(ViewMoreListPageKeys.viewMoreList);
                          },
                        ),
                      ),
                    ),
                  SliverFixedExtentList(
                        delegate: SliverChildBuilderDelegate(MemberCardListCellTap,
                            childCount:5),
                        itemExtent: 57.0),
                  SliverPadding(
                      padding: EdgeInsets.all(5),
                    ),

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
                          height:50,
                          // color: Colors.white,
                          child: ListTitleHeader(
                              title: "代理商概况",
                              subTitle: "查看更多",
                              rightCpnHidden: false,
                              tapAction: () {
                                Get.toNamed<dynamic>(
                                    ViewMoreListPageKeys.viewMoreList,
                                    parameters: {"memberType": "Agent","merchantCode":dic["merchantCode"] as String,"userId":dic["userId"] as String});
                              }),
                        ),
                      ),
                  SliverFixedExtentList(
                        delegate: SliverChildBuilderDelegate(MemberCardListCellTap,
                            childCount:5),
                        itemExtent: 57.0),
                  SliverPadding(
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
                        height:50,
                        // color: Colors.white,
                        child: ListTitleHeader(
                            title: "客户概况",
                            subTitle: "查看更多",
                            rightCpnHidden: false,
                            tapAction: () {
                              Get.toNamed<dynamic>(
                                  ViewMoreListPageKeys.viewMoreList);
                            }),
                      ),
                    ),
                  SliverFixedExtentList(
                        delegate: SliverChildBuilderDelegate(MemberCardListCellTap,
                            childCount: 5 ),
                        itemExtent: 57.0),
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
            // )

          )
      );

  }



  // 列表项
  Widget MemberCardListCellTap(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {

      },
      child: MemberCardListCell(index: index,),
    );
  }


}
