import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

class RecruitmentOrderCell extends StatelessWidget {
  const RecruitmentOrderCell({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: EdgeInsets.only(left: 12,right: 12),
      child:
          Row(children: [
            Expanded(
              flex: 3,
              child: Row(

                children: [
                  Image.asset('assets/images/channel_check_in_process_bg.png', width: 40, height:40,fit: BoxFit.fill,),
                  SizedBox(width: 5,),
                  DSText(
                    data: "商品名称",
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff999999), fontSize: 12),
                    textAlign: TextAlign.left)],
              ),
            ),
            Expanded(
              flex: 1,
              child: DSText(
                  data: "价格",
                  maxLines: 1,
                  style: TextStyle(color: Color(0xff999999), fontSize: 12),
                  textAlign: TextAlign.center),
            ),
            Expanded(
              flex: 1,
              child: DSText(
                  data: "数量",
                  maxLines: 1,
                  style: TextStyle(color: Color(0xff999999), fontSize: 12),
                  textAlign: TextAlign.center),
            ),
            Expanded(
              flex: 1,
              child: DSText(
                  data: "提成",
                  maxLines: 1,
                  style: TextStyle(color: Color(0xff999999), fontSize: 12),
                  textAlign: TextAlign.center),
            ),
          ],),

    );
  }
}
