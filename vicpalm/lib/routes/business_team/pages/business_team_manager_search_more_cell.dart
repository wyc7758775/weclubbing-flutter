import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_partner_list_entity.dart';
import 'package:flutter/material.dart';

class BusinessTeamManagerSearchMoreCell extends StatelessWidget {
  final BusinessTeamPartnerListList model;
  const BusinessTeamManagerSearchMoreCell({Key? key, required this.model})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return layoutCell(context);
  }

  Widget layoutCell(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: EdgeInsets.only(left: 12, right: 12),
        color: Colors.white,
        width: MediaQuery.of(context).size.width - 24,
        height: 80,
        child: Column(
          children: [
            Container(
              height: 50,
              child: Row(
                children: [
                  ClipRRect(
                      borderRadius: BorderRadius.circular(6.0), //弧度
                      child: Image.network(
                        model != null && model.headimg != null
                            ? model.headimg.toString()
                            : "https://img1.baidu.com/it/u=2135439807,148036555&fm=26&fmt=auto&gp=0.jpg",
                        scale: 1.0,
                        width: 40,
                        height: 40,
                      )),
                  SizedBox(
                    width: 10,
                  ),
                  Container(
                    padding: EdgeInsets.only(top: 5, bottom: 5),
                    width:
                        MediaQuery.of(context).size.width - 24 - 24 - 48 - 10,
                    child: Column(
                      children: [
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                  model != null && model.name != null
                                      ? model.name.toString()
                                      : "张真人",
                                  style: TextStyle(
                                      color: Color(0xff000000), fontSize: 12),
                                  textAlign: TextAlign.left),
                              // Row(children: [
                              //   Image.asset("assets/images/ic_launcher_ios.jpg",
                              //     scale: 1.0,
                              //     width: 20,
                              //     height: 20,
                              //   ),
                              //   Text("NO.1",style:TextStyle(color: Color(0xff000000),fontSize: 12),textAlign: TextAlign.right)
                              // ],),
                            ],
                          ),
                          flex: 1,
                        ),
                        Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Container(
                                  width: 75,
                                  child: Text(
                                      model != null && model.role != null
                                          ? (model.role == 2
                                              ? "商家"
                                              : (model.role == 1
                                                  ? "事业合伙人"
                                                  : "共享合伙人"))
                                          : "",
                                      style: TextStyle(
                                          color: Colors.blue, fontSize: 10),
                                      textAlign: TextAlign.left)),
                              // Container(constraints: BoxConstraints(maxWidth: (MediaQuery.of(context).size.width-24-24-48-10-75)/2),width: (MediaQuery.of(context).size.width-24-24-48-10-75)/2,child: Text("订单总数10000",style:TextStyle(color: Color(0xff000000),fontSize: 12),textAlign: TextAlign.left,maxLines: 1,overflow: TextOverflow.ellipsis)),
                              // Container(constraints: BoxConstraints(maxWidth: (MediaQuery.of(context).size.width-24-24-48-10-75)/2),width:(MediaQuery.of(context).size.width-24-24-48-10-75)/2 ,child: Text("总销售额¥100000",style:TextStyle(color: Color(0xff000000),fontSize: 12),textAlign: TextAlign.right,maxLines: 1,overflow: TextOverflow.ellipsis))
                            ],
                          ),
                          flex: 1,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            Container(
              width: MediaQuery.of(context).size.width - 24,
              height: 1,
              color: Color(0xfff0f0f0),
            ),
            SizedBox(
              height: 5,
            ),
            Container(
              height: 20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Container(
                      constraints: BoxConstraints(
                          maxWidth: (MediaQuery.of(context).size.width -
                                  24 -
                                  24 -
                                  10) /
                              3),
                      width:
                          (MediaQuery.of(context).size.width - 24 - 24 - 10) /
                              3,
                      child: Text(
                          "旗下精英" +
                              (model != null && model.subNum != null
                                  ? model.subNum.toString()
                                  : "0"),
                          style:
                              TextStyle(color: Color(0xff000000), fontSize: 12),
                          textAlign: TextAlign.left,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis)),
                  Container(
                      constraints: BoxConstraints(
                          maxWidth: (MediaQuery.of(context).size.width -
                                  24 -
                                  24 -
                                  10) /
                              3),
                      width:
                          (MediaQuery.of(context).size.width - 24 - 24 - 10) /
                              3,
                      child: Text(
                          "订单总数" +
                              (model != null && model.orderCount != null
                                  ? model.orderCount.toString()
                                  : "0"),
                          style:
                              TextStyle(color: Color(0xff000000), fontSize: 12),
                          textAlign: TextAlign.left,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis)),
                  Container(
                      constraints: BoxConstraints(
                          maxWidth: (MediaQuery.of(context).size.width -
                                  24 -
                                  24 -
                                  10) /
                              3),
                      width:
                          (MediaQuery.of(context).size.width - 24 - 24 - 10) /
                              3,
                      child: Text(
                          "总销售额¥" +
                              (model != null && model.orderAmount != null
                                  ? (int.parse(model.orderAmount.toString()) /
                                          100)
                                      .toString()
                                  : "0"),
                          style:
                              TextStyle(color: Color(0xff000000), fontSize: 12),
                          textAlign: TextAlign.left,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis))
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
