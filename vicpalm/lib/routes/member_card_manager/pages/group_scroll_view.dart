import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

class GroupScrollView extends StatelessWidget {
  final List<RecordListHistoryPageForClient> data;
  const GroupScrollView({Key? key,required this.data}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container();
  }

  CustomScrollView sustomScrollView(BuildContext context){

    return
      CustomScrollView(slivers: layoutTable1(context));
  }


  List<Widget> layoutTable1(BuildContext context) {
    List<Widget> l = [];

    Obx(() {
      for (int i = 0; i < 1; i++) {
        // Widget a = SliverToBoxAdapter(
        //   child: Container(
        //     decoration: BoxDecoration(
        //         color: Colors.white,
        //         // 底色
        //         border: Border.all(
        //           color: Color(0xffffffff), //边框颜色
        //           width: 0, //边框宽度
        //         ),
        //         // 边色与边宽度
        //         // borderRadius: BorderRadius.circular(10), // 圆角也可控件一边圆角大小
        //         borderRadius: BorderRadius.only(
        //             topRight: Radius.circular(10),
        //             topLeft: Radius.circular(10)),
        //         //单独加某一边圆角
        //         boxShadow: const [
        //           BoxShadow(
        //             color: Color(0xfff0f0f0), //阴影颜色
        //             blurRadius: 0, //阴影范围
        //             spreadRadius: 0, //阴影浓度
        //           ),
        //         ]),
        //     height: 50,
        //     // color: Colors.white,
        //     child: ListTitleHeader(
        //         title: "代理商概况",
        //         subTitle: "查看更多",
        //         rightCpnHidden: false,
        //         tapAction: () {
        //           Get.toNamed<dynamic>(
        //             ViewMoreListPageKeys.viewMoreList,
        //           );
        //         }),
        //   ),
        // );
        // l.add(a);
        //
        // Widget b =
        // Obx((){return
        //   SliverFixedExtentList(
        //       delegate: SliverChildBuilderDelegate(MemberCardListCellTap,
        //           childCount: _recordListController.recordList[i].value!.length),
        //       itemExtent: 57.0);
        // });
        //
        // l.add(b);

        Widget c = SliverPadding(
          padding: EdgeInsets.all(5),
        );

        l.add(c);
      }
      return Column(children: l);
    });

    return l;
  }





}
