import 'package:com_weclubbing_vicpalm/routes/member_card_manager/pages/member_card_details_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

class MemberCardDetailsCell extends StatelessWidget {
  final int index;
  final String title;
  final IndexCallback onTapItem;
  const MemberCardDetailsCell(
      {Key? key,
      required this.index,
      required this.title,
      required this.onTapItem})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return
        // GestureDetector(
        // onTap: (){this.onTapItem(title);},
        // child:
        Container(
            color: Colors.white,
            width: MediaQuery.of(context).size.width - 24,
            height: 48,
            child: buildCommontCell(context, this.title));
    // );
  }

  Widget buildCommontCell(BuildContext context, String title) {
    return Container(
      padding: EdgeInsets.only(left: 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  overflow: TextOverflow.clip,
                  maxLines: 5,
                  style: TextStyle(
                    color: Color(0xff37424D), //设置字体颜色
                    fontSize: 14, //设置字体大小
                  )),
              Row(children: [
                // this.index==1?
                // ClipRRect(
                //   borderRadius: BorderRadius.circular(7),
                //   child: Container(constraints: BoxConstraints(minWidth: 30),height:14 ,alignment: Alignment.center,color: Color(0xffFF2D55),child:Text("99+",overflow:TextOverflow.clip,maxLines: 5,style: TextStyle(
                //     color: Color(0xffffffff), //设置字体颜色
                //     fontSize: 10, //设置字体大小
                //   )) ,),
                // ):SizedBox(),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14.0,
                )
              ])
            ],
          ),
          // Container(color: Color(0xffEEEEEE),height: 1,width:MediaQuery.of(context).size.width-29 ,)
        ],
      ),
    );
  }
}
