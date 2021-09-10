import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_list_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/pages/subbranch_cell_page.dart';

import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/nav_bar/nav_bar.dart';
import 'package:weclubbing_design/widgets/search/search.dart';
import 'package:weclubbing_design/widgets/text/text.dart';
import 'package:weclubbing_design/widgets/touchable/touchable.dart';


@GetXRouteGetPage(
    name: MemberCardManagerKeys.memberCardListManager)
class MemberCardListPage extends StatelessWidget {
  const MemberCardListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
      Container(
        decoration: BoxDecoration(
          color: Colors.white,
          image: DecorationImage(
            alignment: Alignment.topCenter,
            image: AssetImage('assets/images/bg.png'),
            fit: BoxFit.fitWidth,
          ),
        ),

          child:Scaffold(
    backgroundColor: Colors.transparent,
    appBar:  AppBar(
      elevation: 0,
      backgroundColor: Colors.transparent,
      centerTitle: false,
      title: const Text(
        "会员卡",
        style: TextStyle(
          fontSize: 16,
        ),
      ),
      actions: [
        Container(
          padding: EdgeInsets.only(right: 12,top: 10,bottom: 8),
          width: MediaQuery.of(context).size.width-140,

          // color:Colors.red ,
          child: Container(
            height: 24,
            padding: EdgeInsets.only(left: 10),
            decoration: BoxDecoration(
              color: Colors.white, // 底色
              border: Border.all(
                color: const Color(0xfff0f0f0), //边框颜色
                width: 0.5, //边框宽度
              ), // 边色与边宽度
              borderRadius: BorderRadius.circular(30), // 圆角也可控件一边圆角大小
              //borderRadius: BorderRadius.only(
              //  topRight: Radius.circular(10),
              // bottomRight: Radius.circular(10)) //单独加某一边圆角
              // boxShadow: const [
              //   BoxShadow(
              //     color: Color(0xfff0f0f0), //阴影颜色
              //     blurRadius: 2, //阴影范围
              //     spreadRadius: 12, //阴影浓度
              //   ),
              // ]
            ),
            child: TextField(
              onChanged: (String text) => {
                print(text),
              },
              // key: tfKey ,
              // maxLength:12,
              decoration: const InputDecoration(
                  hintText: "搜索公司名寻找会员卡",
                  // border: OutlineInputBorder(
                  //     borderRadius:
                  //         BorderRadius.circular(5.0),
                  //     borderSide:  BorderSide()),
                  enabledBorder:
                  UnderlineInputBorder(
                    borderSide:
                    BorderSide(color: Colors.transparent),
                  ),
                  focusedBorder:
                  UnderlineInputBorder(
                    borderSide:
                    BorderSide(color: Colors.transparent),
                  )
              ),
            ),
          )
          // DSSearch(placeholder: "请输入关键字",value: "searchStr.value",showIcon: true,showClear: false,onChange:(v){
          //   // searchStr(v);
          // },),
        ),
        // GestureDetector(
        //   onTap: () {},
        //   child: Container(
        //     alignment: Alignment.center,
        //     padding: const EdgeInsets.only(
        //       right: 16,
        //     ),
        //     child: DSTouchable(
        //       // onPress: handleEditOrDelete,
        //       child: DSText(
        //         data: "编辑/删除",
        //         style: TextStyle(
        //           color: DSColors.white,
        //         ),
        //       ),
        //     ),
        //   ),
        // ),
      ],
    ),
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
            child: ListView.separated(

                padding: const EdgeInsets.only(left: 12, right: 12,top: 10),
                itemCount: 5,
                separatorBuilder: (context, index) {
                  return Container(
                    // color: const Color(0xfff5f5f5),
                    height: 10,
                  );
                },
                itemBuilder: (context, index) {
                  // /*加载到底部时且集合数量小于100的话，获取更多数据*/
                  // if (index == list.length - 1 && list.length < 100) {
                  //   _getMoreData(index);
                  // }

                  return GestureDetector(
                    onTap: (){

//                        Get.toNamed<dynamic>(BusinessTeamManagerPageKeys.businessTeamManager);
                      Get.toNamed<dynamic>(MemberCardManagerKeys.memberCardDetailsManager);

                    },
                    child: MemberCardListCell(index: index,),
                  ); //layoutCell(context,index);
                }),
          ),
    // )

              )
              );

          //   ],
          //
          //
          //
          // ),


    // );
  }
}
