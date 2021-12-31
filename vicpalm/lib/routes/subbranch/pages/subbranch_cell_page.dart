import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

///
class SubbranchCell extends StatelessWidget {
  ///
  final int cell_index;
  final SubbranchListList subbranchModel;
  SubbranchCell(
      {Key? key, required this.cell_index, required this.subbranchModel})
      : super(key: key);

  ///
  List<String> cellItemList = [
    '总营业额(元)',
    '订单(个)',
    '客户量(人)',
  ];

  @override
  Widget build(BuildContext context) {
    return layoutCell(context, cell_index);
  }

  ///绘制cell
  Widget layoutCell(BuildContext context, int index) {
    return Container(
      width: MediaQuery.of(context).size.width - 24,
      height: 180,
      decoration: BoxDecoration(
        color: Colors.white, // 底色
        border: Border.all(
          color: const Color(0xfff0f0f0), //边框颜色
          width: 0.5, //边框宽度
        ), // 边色与边宽度
        borderRadius: BorderRadius.circular(12), // 圆角也可控件一边圆角大小
        //borderRadius: BorderRadius.only(
        //  topRight: Radius.circular(10),
        // bottomRight: Radius.circular(10)) //单独加某一边圆角
        // boxShadow: const [BoxShadow(
        //   color: Color(0xfff0f0f0), //阴影颜色
        //   blurRadius: 2, //阴影范围
        //   spreadRadius: 12, //阴影浓度
        // ),
        // ]
      ),
      child: Column(
        children: [
          ///头像一行
          Container(
            height: 60,
            padding: EdgeInsets.only(right: 12),
            child: Row(
              children: [
                Container(
                  width: 60,
                  padding: EdgeInsets.only(left: 12, top: 12),
                  child: Stack(
                    children: [
                      Positioned(
                          bottom: 0,
                          child: ClipRRect(
                              borderRadius: BorderRadius.circular(24.0), //弧度
                              child: Image.network(
                                subbranchModel != null &&
                                        subbranchModel.headImg != null
                                    ? subbranchModel.headImg.toString()
                                    : "",
                                scale: 1.0,
                                width: 48,
                                height: 48,
                              ))),
                      // SizedBox(width: 10,),
                      Positioned(
                        bottom: 0,
                        child: Container(
                            alignment: Alignment.center,
                            width: index > 2 ? 0 : 48,
                            height: index > 2 ? 0 : 20,
                            decoration: BoxDecoration(
                                color: index == 0
                                    ? Color(0xff2E6DFF)
                                    : Color(0xff5ABDFF), // 底色
                                border: Border.all(
                                  color: index == 0
                                      ? Color(0xff2E6DFF)
                                      : Color(0xff5ABDFF), //边框颜色
                                  width: 0, //边框宽度
                                ), // 边色与边宽度
                                borderRadius:
                                    BorderRadius.circular(10), // 圆角也可控件一边圆角大小
                                //borderRadius: BorderRadius.only(
                                //  topRight: Radius.circular(10),
                                // bottomRight: Radius.circular(10)) //单独加某一边圆角
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0xfff0f0f0), //阴影颜色
                                    blurRadius: 0, //阴影范围
                                    spreadRadius: 0, //阴影浓度
                                  ),
                                ]),
                            child: Text(
                                index > 2 ? "" : "TOP" + (index + 1).toString(),
                                style: TextStyle(
                                    color: Color(0xffffffff), fontSize: 12),
                                textAlign: TextAlign.center)),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: 8,
                ),

                ///标题，电话，地址
                Expanded(
                    child: Container(
                  padding: EdgeInsets.only(top: 12),
                  color: Colors.white,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            child: Row(
                              children: [
                                Container(
                                    constraints: BoxConstraints(
                                      maxWidth:
                                          MediaQuery.of(context).size.width -
                                              48 -
                                              48 -
                                              8 * 3 -
                                              40 -
                                              90,
                                    ),
                                    child: Text(
                                        subbranchModel != null &&
                                                subbranchModel.merchantName !=
                                                    null
                                            ? subbranchModel.merchantName!
                                            : "",
                                        overflow: TextOverflow.ellipsis,
                                        maxLines: 1,
                                        style: TextStyle(
                                            color: Color(0xff27292B),
                                            fontSize: 14),
                                        textAlign: TextAlign.left)),
                                SizedBox(
                                  width: 8,
                                ),
                                Container(
                                    width: 90,
                                    child: Text(
                                        subbranchModel != null &&
                                                subbranchModel.phone != null
                                            ? subbranchModel.phone!
                                            : "",
                                        style: TextStyle(
                                            color: Color(0xff27292B),
                                            fontSize: 13),
                                        textAlign: TextAlign.left)),
                              ],
                            ),
                          ),
                          Container(
                              width: 40,
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text("详情",
                                        style: TextStyle(
                                            color: Color(0xffDADEE2),
                                            fontSize: 12),
                                        textAlign: TextAlign.right),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: Color(0xffDADEE2),
                                      size: 12,
                                    )
                                  ]))
                        ],
                      ),
                      SizedBox(
                        height: 4,
                      ),
                      Container(
                          height: 18,
                          child: Text(
                              subbranchModel != null &&
                                      subbranchModel.address != null
                                  ? subbranchModel.address!
                                  : "",
                              style: TextStyle(
                                  color: Color(0xff858C96), fontSize: 13),
                              textAlign: TextAlign.left))
                    ],
                  ),
                ))
              ],
            ),
          ),

          // ///数据
          // ///
          // GridView.extent(
          //     maxCrossAxisExtent: 150.0,
          //     padding: const EdgeInsets.all(4.0),
          //     mainAxisSpacing: 4.0,
          //     crossAxisSpacing: 4.0,
          //     children: [Image.asset('assets/images/ic_launcher_ios.jpg',width: 48,height: 48,)]
          // ),
          SizedBox(
            height: 13,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                  width: 100,
                  height: 50,
                  child: layoutItem(
                      context,
                      index,
                      cellItemList[0],
                      subbranchModel != null && subbranchModel.amount != null
                          ? ((subbranchModel.amount as int) / 100).toString()
                          : "")),
              Container(
                  width: 100,
                  height: 50,
                  child: layoutItem(
                      context,
                      index,
                      cellItemList[1],
                      subbranchModel != null &&
                              subbranchModel.orderCount != null
                          ? subbranchModel.orderCount.toString()
                          : "")),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                  width: 100,
                  height: 50,
                  child: layoutItem(
                      context,
                      index,
                      cellItemList[2],
                      subbranchModel != null && subbranchModel.userCount != null
                          ? subbranchModel.userCount.toString()
                          : "")),
              Container(
                  width: 100,
                  height: 50,
                  child: layoutItem(context, index, "", "")),
            ],
          )
        ],
      ),
    );
  }

  Widget layoutItem(
      BuildContext context, int index, String title, String subStr) {
    return Column(
      children: [
        Text(title,
            maxLines: 1,
            style: TextStyle(color: Color(0xff858C96), fontSize: 13),
            textAlign: TextAlign.left),
        SizedBox(
          height: 5,
        ),
        Text(subStr,
            maxLines: 1,
            style: TextStyle(color: Color(0xff27292B), fontSize: 14),
            textAlign: TextAlign.left),
      ],
    );
  }
}
