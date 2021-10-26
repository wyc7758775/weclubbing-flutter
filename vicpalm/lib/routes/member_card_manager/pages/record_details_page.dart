import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_cell.dart';

import 'package:flutter/material.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

export 'package:com_weclubbing_vicpalm/routes/member_card_manager/constants/page_keys.dart';

@GetXRouteGetPage(name: MemberCardManagerKeys.recordDetailsPage)
class RecordDetailsPage extends StatelessWidget {
  // const MemberCardDetailsPage({Key? key}) : super(key: key);
  var list = ['w', '我的券', '立即充值', '商家首页', ""];
  Map<String, dynamic> dic = Get.parameters;
  RecordListHistoryPageForClientValue model =
      Get.arguments as RecordListHistoryPageForClientValue;

  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Color(0xffF6F6F6),
          image: DecorationImage(
            alignment: Alignment.topCenter,
            image: AssetImage('assets/images/bg.png'),
            fit: BoxFit.fitWidth,
          ),
        ),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.transparent,
            centerTitle: true,
            title: Text(
              (dic["title"] as String) + "详情",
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
                padding: const EdgeInsets.only(left: 12, right: 12, top: 10),
                itemCount: 1,
                separatorBuilder: (context, index) {
                  return Container(
                    color: index == 0
                        ? const Color(0xffffffff)
                        : const Color(0xffeeeeee),
                    height: index == 0 ? 50 : 1,
                  );
                },
                itemBuilder: (context, index) {
                  // /*加载到底部时且集合数量小于100的话，获取更多数据*/
                  // if (index == list.length - 1 && list.length < 100) {
                  //   _getMoreData(index);
                  // }

                  return GestureDetector(
                    onTap: () {
//                        Get.toNamed<dynamic>(BusinessTeamManagerPageKeys.businessTeamManager);
//                         Get.toNamed<dynamic>(MemberCardManagerKeys.memberCardListManager);
                    },
                    child: index > 3
                        ? SizedBox()
                        : index == 0
                            ? headerLayout(context)
                            : MemberCardDetailsCell(
                                index: index,
                                title: list[index],
                                onTapItem: (dynamic v) {
                                  print(v);
                                  Get.toNamed<dynamic>(
                                      MemberCardManagerKeys.ticketListPage,
                                      parameters: {"title": v as String});
                                },
                              ),
                  ); //layoutCell(context,index);
                }),
          ),
          // )
        ));

    //   ],
    //
    //
    //
    // ),

    // );
  }

  Widget headerLayout(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        color: Colors.white,
        width: MediaQuery.of(context).size.width - 24,
        height: 235,
        child: Expanded(
          child: Stack(
            children: [
              Positioned(
                child: Container(
                  height: 70,
                  width: 100,
                  padding: EdgeInsets.only(left: 12, right: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 32,
                      ),
                      ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            model.iconUrl.toString(),
                            width: 40,
                            height: 40,
                          )),
                      SizedBox(
                        height: 10,
                      ),
                      Container(
                        height: 17,
                        child: DSText(
                            data: model.remarks,
                            overflow: TextOverflow.clip,
                            maxLines: 5,
                            style: TextStyle(
                              color: Color(0xff37424D), //设置字体颜色
                              fontSize: 12, //设置字体大小
                            )),
                      ),
                      Container(
                        height: 33,
                        child: DSText(
                            data: (model.value!.toInt() > 00 ? "+" : "-") +
                                model.valueStr.toString(),
                            overflow: TextOverflow.clip,
                            maxLines: 5,
                            style: TextStyle(
                              color: Color(0xff37424D), //设置字体颜色
                              fontSize: 24, //设置字体大小
                            )),
                      ),
                      SizedBox(
                        height: 23,
                      ),
                      Container(
                        width: MediaQuery.of(context).size.width - 48,
                        height: 1,
                        color: Color(0xffD8D8D8),
                      ),
                      SizedBox(
                        height: 28,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSText(
                              data: "变动时间   ",
                              overflow: TextOverflow.clip,
                              maxLines: 5,
                              style: TextStyle(
                                color: Color(0xffA0A0A0), //设置字体颜色
                                fontSize: 12, //设置字体大小
                              )),
                          DSText(
                              data: model.modifiedTime,
                              overflow: TextOverflow.clip,
                              maxLines: 5,
                              style: TextStyle(
                                color: Color(0xff37424D), //设置字体颜色
                                fontSize: 12, //设置字体大小
                              ))
                        ],
                      ),
                      (dic["title"] as String) == "预充值"
                          ? Column(
                              children: [
                                SizedBox(
                                  height: 5,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    DSText(
                                        data: "使用券       ",
                                        overflow: TextOverflow.clip,
                                        maxLines: 5,
                                        style: TextStyle(
                                          color: Color(0xffA0A0A0), //设置字体颜色
                                          fontSize: 12, //设置字体大小
                                        )),
                                    DSText(
                                        data: model.modifiedTime,
                                        overflow: TextOverflow.clip,
                                        maxLines: 5,
                                        style: TextStyle(
                                          color: Color(0xff37424D), //设置字体颜色
                                          fontSize: 12, //设置字体大小
                                        ))
                                  ],
                                )
                              ],
                            )
                          : SizedBox()
                    ],
                  ),
                ),
                top: 0,
                left: 0,
                right: 0,
                bottom: 0,
              )
            ],
          ),
        ),
      ),
    );
  }
}
