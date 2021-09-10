import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/theme.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_cell.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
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
    name: MemberCardManagerKeys.memberCardDetailsManager)
class MemberCardDetailsPage extends StatelessWidget {
  // const MemberCardDetailsPage({Key? key}) : super(key: key);
  var list = [
    'w',
    '我的券',
    '立即充值',
    '商家首页',
    ""
  ];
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
              centerTitle: true,
              title: const Text(
                "会员卡详情",
                style: TextStyle(
                  fontSize: 16,
                ),
              ),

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
                      color: index==0?const Color(0xffffffff):const Color(0xffeeeeee),
                      height: index==0?50:1,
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
                        Get.toNamed<dynamic>(MemberCardManagerKeys.memberCardListManager);

                      },
                      child: index>3?SizedBox():index==0?MemberCardDetailsHeader(index: index,onTapItem: (dynamic v){
                        print(v);
                        Get.toNamed<dynamic>(MemberCardManagerKeys.recordListPage,parameters: {"title":v as String});
                      },):MemberCardDetailsCell(index: index,title: list[index],),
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
