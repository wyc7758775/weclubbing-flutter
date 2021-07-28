import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

class GoodsAnalysisTitleView extends StatelessWidget {
  const GoodsAnalysisTitleView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(left: 12,right: 12),
      child: Row(children: [Expanded(
        flex:3,
        child: DSText(
            data: "商品名称",
            maxLines: 1,
            style: TextStyle(color: Color(0xff858C96), fontSize: 11),
            textAlign: TextAlign.left),
      ),Expanded(
        flex:1,
        child: DSText(
            data: "订单量",
            maxLines: 1,
            style: TextStyle(color: Color(0xff858C96), fontSize: 11),
            textAlign: TextAlign.center),
      ),Expanded(
        flex:1,
        child: DSText(
            data: "销售金额",
            maxLines: 1,
            style: TextStyle(color: Color(0xff858C96), fontSize: 11),
            textAlign: TextAlign.center),
      ),Expanded(
        flex:1,
        child: DSText(
            data: "分享次数",
            maxLines: 1,
            style: TextStyle(color: Color(0xff858C96), fontSize: 11),
            textAlign: TextAlign.center),
      )],),
    );
  }
}
