import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

class RecruitmentGoodsCell extends StatelessWidget {
  const RecruitmentGoodsCell({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width:(MediaQuery.of(context).size.width-34)/2, height:(MediaQuery.of(context).size.width-24)/3+90,
      child:Column(
        children: [
          SizedBox(height: 10,),
          Image.network('https://img0.baidu.com/it/u=1505896192,2677879961&fm=26&fmt=auto&gp=0.jpg', width: (MediaQuery.of(context).size.width-60)/3, height:(MediaQuery.of(context).size.width-60)/3,fit: BoxFit.fill,),
          SizedBox(height: 5,),
          DSText(
              data: "全民分享赚佣金",
              maxLines: 1,
              style: TextStyle(color: Color(0xff999999), fontSize: 12),
              textAlign: TextAlign.center),
          SizedBox(height: 10,),
          Container(width: (MediaQuery.of(context).size.width-24)/3-10,height: 0.1,color: Colors.grey,),
          SizedBox(height: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              layoutItem(context, "0.00", "总数量"),
              SizedBox(width: 10,),
              layoutItem(context, "0", "总收益"),
            ],
          )

        ],
      ),

    );
  }

  Widget layoutItem(BuildContext context,String title,String subStr){
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        DSText(
            data: title,
            maxLines: 1,
            style: TextStyle(color: Color(0xff999999), fontSize: 14),
            textAlign: TextAlign.left),
        SizedBox(height: 5,),
        ClipRRect(
          borderRadius: BorderRadius.circular(7),
          child: Container(
            alignment: Alignment.center,
            width: 40,
            height: 14,
            color: Colors.grey,
            child: DSText(
                data: subStr,
                maxLines: 1,
                style: TextStyle(color: Color(0xffffffff), fontSize: 10),
                textAlign: TextAlign.left),
          ),
        ),
      ],);
  }


}
