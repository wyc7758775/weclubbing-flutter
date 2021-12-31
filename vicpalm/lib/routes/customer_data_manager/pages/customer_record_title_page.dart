import 'package:flutter/material.dart';

class CustomerRecordTitleView extends StatelessWidget {
  const CustomerRecordTitleView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(left: 12, right: 12),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text("类型",
                maxLines: 1,
                style: TextStyle(color: Color(0xff858C96), fontSize: 11),
                textAlign: TextAlign.left),
          ),
          SizedBox(
            width: 4,
          ),
          Expanded(
            flex: 3,
            child: Text("名称",
                maxLines: 3,
                style: TextStyle(color: Color(0xff858C96), fontSize: 11),
                textAlign: TextAlign.center),
          ),
          SizedBox(
            width: 4,
          ),
          Expanded(
            flex: 2,
            child: Text("时间",
                maxLines: 1,
                style: TextStyle(color: Color(0xff858C96), fontSize: 11),
                textAlign: TextAlign.center),
          ),
          SizedBox(
            width: 4,
          ),
          Expanded(
            flex: 1,
            child: Text("浏览次数",
                maxLines: 1,
                style: TextStyle(color: Color(0xff858C96), fontSize: 11),
                textAlign: TextAlign.center),
          ),
          //   Expanded(
          //   flex:1,
          //   child: Text(
          //       data: "分享次数",
          //       maxLines: 1,
          //       style: TextStyle(color: Color(0xff858C96), fontSize: 11),
          //       textAlign: TextAlign.center),
          // )
        ],
      ),
    );
  }
}
