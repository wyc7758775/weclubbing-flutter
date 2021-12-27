import 'package:flutter/material.dart';

class RecruitmentOrderHeader extends StatelessWidget {
  const RecruitmentOrderHeader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 12, right: 12),
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 16,
                  color: Colors.grey,
                  child: Text("进行中",
                      maxLines: 1,
                      style: TextStyle(color: Colors.white, fontSize: 12),
                      textAlign: TextAlign.left),
                ),
              ),
              SizedBox(
                width: 10,
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  alignment: Alignment.center,
                  width: 50,
                  height: 16,
                  color: Colors.blue,
                  child: Text("已完成",
                      maxLines: 1,
                      style: TextStyle(color: Colors.white, fontSize: 12),
                      textAlign: TextAlign.left),
                ),
              )
            ],
          ),
          SizedBox(
            height: 5,
          ),
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Text("商品名称",
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff999999), fontSize: 12),
                    textAlign: TextAlign.left),
              ),
              Expanded(
                flex: 1,
                child: Text("价格",
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff999999), fontSize: 12),
                    textAlign: TextAlign.center),
              ),
              Expanded(
                flex: 1,
                child: Text("数量",
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff999999), fontSize: 12),
                    textAlign: TextAlign.center),
              ),
              Expanded(
                flex: 1,
                child: Text("提成",
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff999999), fontSize: 12),
                    textAlign: TextAlign.center),
              ),
            ],
          )
        ],
      ),
    );
  }
}
