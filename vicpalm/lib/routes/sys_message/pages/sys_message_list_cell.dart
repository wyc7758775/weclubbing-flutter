import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/sys_message/models/sys_msg_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SysMessageListCell extends StatelessWidget {
  ///
  final int cell_index;
  final SysMsgList? model;

  ///
  const SysMessageListCell(
      {Key? key, required this.cell_index, required this.model})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    // return cell_index%2==0?layoutViews(context, cell_index):layoutViews2(context, cell_index);
    if (model != null && model!.msgType != null) {
      // if (model!.msgType=="msg.type.other"){
      //   return layoutAnotherViews(context, cell_index);
      // }else if (model!.msgType=="msg.type.order"){
      //   return layoutOrderMsgView(context, cell_index);
      // }else if (model!.msgType=="msg.type.clerk"){
      //   return layoutCardViews(context, cell_index);
      // }else if (model!.msgType=="msg.type.event"){
      //   return layoutGoodsMsgView(context, cell_index);
      // }else if (model!.msgType=="msg.type.product"){
      //   return layoutSourceGoodsMsgView(context, cell_index);
      // }else if (cell_index==5){
      //   return layoutDaShangMsgView(context, cell_index);
      // }else if (model!.msgType=="msg.type.productagent"){
      //   return layoutAgentMsgView(context, cell_index);
      // }else if (model!.msgType=="msg.type.checkin"){
      //   return layoutOgnInfoMsgView(context, cell_index);
      // }else if ("msg.type.news"){
      //   return layoutDaShangMsgView(context, cell_index);
      // }else if (cell_index==7){
      //   return layoutDaShangMsgView(context, cell_index);
      // }else if (cell_index==7){
      //   return layoutDaShangMsgView(context, cell_index);
      // }else if (cell_index==7){
      //   return layoutDaShangMsgView(context, cell_index);
      // }else{
      //   return layoutAnotherViews(context, cell_index);
      // }

      if (model!.msgType == 'msg.type.clerk') {
        return layoutCardViews(context, cell_index);
      } else if (model!.msgType == 'msg.type.checkin') {
        return layoutOgnInfoMsgView(context, cell_index);
      } else if (model!.msgType == 'msg.type.other') {
        return layoutAnotherViews(context, cell_index);
      } else if (model!.msgType == 'msg.type.product') {
        //产品，制品；

      } else if (model!.msgType == 'msg.type.order') {
        return layoutOrderMsgView(context, cell_index);
      } else if (model!.msgType == 'msg.type.event') {
        //事件，大事
        if (model!.type == "eventTicket") {
        } else {}
      } else if (model!.msgType == 'msg.type.productagent') {
      } else if (model!.msgType == 'msg.type.gift') {
      } else if (model!.msgType == 'msg.type.collect') {
        //采集；收藏

      } else if (model!.msgType == 'msg.type.news') {
        //新闻，消息

      } else if (model!.msgType == 'msg.type.merchant') {
        //商人，（尤指外贸）批发商

      } else {}

      return layoutAnotherViews(context, cell_index);
    } else {
      return layoutAnotherViews(context, cell_index);
    }
  }

  Widget layoutAnotherViews(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width,
          constraints: BoxConstraints(
            //   maxHeight: 204,
            minHeight: 77,
          ),
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(right: 12, top: 10),
                  color: Colors.white,
                  height: 44,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width -
                                12 * 4 -
                                14 -
                                4 -
                                60),
                        child: const Text("深井冰送的话从vs顶级皮哦",
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                                color: Color(0xff000000), fontSize: 15),
                            textAlign: TextAlign.left),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: 55),
                            child: const Text("昨天",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                                textAlign: TextAlign.right),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Container(
                                  width: 4, height: 4, color: Colors.red)),
                          // Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                        ],
                      )
                    ],
                  )),
              SizedBox(
                height: 5,
              ),
              Container(
                // constraints: BoxConstraints(
                //     maxWidth: MediaQuery.of(context).size.width-12*4,
                //   maxHeight: 46
                // ),
                alignment: Alignment.topLeft,
                child: const Text("送的话从vs顶级皮哦",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(color: Color(0xff484848), fontSize: 15),
                    textAlign: TextAlign.left),
              ),
              SizedBox(
                height: 10,
              )
            ],
          )),
    );
  }

  Widget layoutCardViews(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width,
          constraints: BoxConstraints(
            //   maxHeight: 204,
            minHeight: 77,
          ),
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(right: 12, top: 10),
                  color: Colors.white,
                  height: 44,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width -
                                12 * 4 -
                                14 -
                                4 -
                                60),
                        child: const Text("深井冰送的话从vs顶级皮哦",
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                                color: Color(0xff000000), fontSize: 15),
                            textAlign: TextAlign.left),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: 55),
                            child: const Text("昨天",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                                textAlign: TextAlign.right),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Container(
                                  width: 4, height: 4, color: Colors.red)),
                          // Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                        ],
                      )
                    ],
                  )),
              SizedBox(
                height: 5,
              ),
              Image.network(
                "https://img1.baidu.com/it/u=2214229455,2895538812&fm=26&fmt=auto",
                scale: 1.0,
                width: MediaQuery.of(context).size.width - 12 * 4,
                height: 100,
                fit: BoxFit.fitWidth,
              ),
              SizedBox(
                height: 5,
              ),
              Container(
                // constraints: BoxConstraints(
                //     maxWidth: MediaQuery.of(context).size.width-12*4,
                //     maxHeight: 46
                // ),
                alignment: Alignment.topLeft,
                child: const Text("送的话从vs顶级皮哦",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(color: Color(0xff484848), fontSize: 15),
                    textAlign: TextAlign.left),
              ),
              SizedBox(
                height: 10,
              )
            ],
          )),
    );
  }

  Widget layoutViews2(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width,
          height: 140,
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(right: 12, top: 10),
                  color: Colors.white,
                  height: 40,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                                  scale: 1.0,
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                constraints: BoxConstraints(maxWidth: 100),
                                child: const Text("深井冰送的话从vs顶级皮哦",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff999999), fontSize: 14),
                                    textAlign: TextAlign.left),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width -
                                  12 * 4 -
                                  60 -
                                  20 -
                                  100 -
                                  10,
                            ),
                            alignment: Alignment.centerRight,
                            child: const Text("泥润护肤｜护肤生活频道",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 10),
                                textAlign: TextAlign.right),
                          )
                        ],
                      ),
                      Row(
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: 55),
                            child: const Text("昨天",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                                textAlign: TextAlign.right),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Container(
                                  width: 4, height: 4, color: Colors.red)),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 12.0,
                            color: Colors.grey,
                          )
                        ],
                      )
                    ],
                  )),
              SizedBox(
                height: 10,
              ),
              Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width - 12 * 4,
                ),
                alignment: Alignment.topLeft,
                child: const Text(
                    "深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(color: Color(0xff27292B), fontSize: 14),
                    textAlign: TextAlign.left),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                padding: EdgeInsets.only(left: 12, right: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      constraints: BoxConstraints(
                        maxWidth:
                            MediaQuery.of(context).size.width - 12 * 4 - 80,
                      ),
                      alignment: Alignment.centerLeft,
                      child: const Text("¥800",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: TextStyle(color: Colors.red, fontSize: 16),
                          textAlign: TextAlign.left),
                    ),
                    Container(
                      decoration: new BoxDecoration(
                        border: new Border.all(
                            color: Color(0xFFFF0000), width: 0.5), // 边色与边宽度
                        color: Color(0xFFffffff), // 底色
                        //        borderRadius: new BorderRadius.circular((20.0)), // 圆角度
                        borderRadius: BorderRadius.circular(4), // 也可控件一边圆角大小
                      ),
                      constraints: BoxConstraints(
                        maxWidth: 70,
                      ),
                      alignment: Alignment.center,
                      child: const Text("原价商品",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                          style: TextStyle(color: Colors.red, fontSize: 14),
                          textAlign: TextAlign.center),
                    )
                  ],
                ),
              )
            ],
          )),
    );
  }

  Widget layoutOrderMsgView(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width,
          height: 146,
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(right: 12, top: 10),
                  color: Colors.white,
                  height: 44,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                                  scale: 1.0,
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                constraints: BoxConstraints(maxWidth: 100),
                                child: const Text("深井冰送的话从vs顶级皮哦",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff999999), fontSize: 14),
                                    textAlign: TextAlign.left),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width -
                                  12 * 4 -
                                  60 -
                                  20 -
                                  100 -
                                  10,
                            ),
                            alignment: Alignment.centerRight,
                            child: const Text("泥润护肤｜护肤生活频道",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 10),
                                textAlign: TextAlign.right),
                          )
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: 55 + 12),
                            child: const Text("昨天",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                                textAlign: TextAlign.right),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Container(
                                  width: 4, height: 4, color: Colors.red)),
                          // Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                        ],
                      )
                    ],
                  )),
              // SizedBox(height: 10,),
              Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width - 12 * 4,
                ),
                height: 90,
                alignment: Alignment.topLeft,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                        scale: 1.0,
                        width: 90,
                        height: 90,
                      ),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Container(
                      constraints: BoxConstraints(
                        maxWidth:
                            MediaQuery.of(context).size.width - 12 * 4 - 90 - 8,
                      ),
                      height: 90,
                      color: Colors.white,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                          12 * 4 -
                                          90 -
                                          8 -
                                          5) /
                                      2,
                                ),
                                child: const Text(
                                    "深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff484848), fontSize: 15),
                                    textAlign: TextAlign.left),
                              ),
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                          12 * 4 -
                                          90 -
                                          8 -
                                          5) /
                                      2,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      width: 8,
                                      child: const Text("¥",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xff484848),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                        maxWidth:
                                            (MediaQuery.of(context).size.width -
                                                        12 * 4 -
                                                        90 -
                                                        8 -
                                                        5) /
                                                    2 -
                                                24,
                                      ),
                                      child: const Text("20000.",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xff484848),
                                              fontSize: 15),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      width: 16,
                                      child: const Text("00",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xff484848),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              Container(
                                width: (MediaQuery.of(context).size.width -
                                        12 * 4 -
                                        90 -
                                        8 -
                                        5) -
                                    50,
                                child: const Text("规格：默认",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff858C96), fontSize: 13),
                                    textAlign: TextAlign.left),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: 40,
                                ),
                                child: const Text("x1",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff858C96), fontSize: 13),
                                    textAlign: TextAlign.left),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 18,
                          ),
                          Row(
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                          12 * 4 -
                                          90 -
                                          8 -
                                          10) /
                                      2,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      width: 30,
                                      child: const Text("总价",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xff484848),
                                              fontSize: 15),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      width: 8,
                                      child: const Text("¥",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xff484848),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                        maxWidth:
                                            (MediaQuery.of(context).size.width -
                                                        12 * 4 -
                                                        90 -
                                                        8 -
                                                        10) /
                                                    2 -
                                                16 -
                                                30,
                                      ),
                                      child: const Text("20000.",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xff484848),
                                              fontSize: 15),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      width: 16,
                                      child: const Text("00",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xff484848),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                          12 * 4 -
                                          90 -
                                          8 -
                                          10) /
                                      2,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      width: 45,
                                      child: const Text("实付款",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 15),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      width: 8,
                                      child: const Text("¥",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                        maxWidth:
                                            (MediaQuery.of(context).size.width -
                                                        12 * 4 -
                                                        90 -
                                                        8 -
                                                        10) /
                                                    2 -
                                                50 -
                                                16 -
                                                3,
                                      ),
                                      child: const Text("20000.",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 15),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                          maxWidth: 16, minWidth: 0),
                                      child: const Text("00",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Widget layoutGoodsMsgView(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width,
          height: 146,
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(right: 12, top: 10),
                  color: Colors.white,
                  height: 44,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                                  scale: 1.0,
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                constraints: BoxConstraints(maxWidth: 100),
                                child: const Text("深井冰送的话从vs顶级皮哦",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff999999), fontSize: 14),
                                    textAlign: TextAlign.left),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width -
                                  12 * 4 -
                                  60 -
                                  20 -
                                  100 -
                                  10,
                            ),
                            alignment: Alignment.centerRight,
                            child: const Text("新商品上架",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 10),
                                textAlign: TextAlign.right),
                          )
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: 55 + 12),
                            child: const Text("昨天",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                                textAlign: TextAlign.right),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Container(
                                  width: 4, height: 4, color: Colors.red)),
                          // Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                        ],
                      )
                    ],
                  )),
              // SizedBox(height: 10,),
              Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width - 12 * 4,
                ),
                height: 90,
                alignment: Alignment.topLeft,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                        scale: 1.0,
                        width: 90,
                        height: 90,
                      ),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Container(
                      constraints: BoxConstraints(
                        maxWidth:
                            MediaQuery.of(context).size.width - 12 * 4 - 90 - 8,
                      ),
                      height: 90,
                      color: Colors.white,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                      12 * 4 -
                                      90 -
                                      8 -
                                      5),
                                ),
                                child: const Text(
                                    "深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff484848), fontSize: 15),
                                    textAlign: TextAlign.left),
                              ),
                              // Container(
                              //   constraints: BoxConstraints(
                              //     maxWidth: (MediaQuery.of(context).size.width-12*4-90-8-5)/2,
                              //   ),
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.end,
                              //     crossAxisAlignment: CrossAxisAlignment.end,
                              //     children: [
                              //       Container(
                              //         width: 8,
                              //         child: const Text(
                              //        "¥",
                              //             overflow: TextOverflow.ellipsis,
                              //             maxLines: 1,
                              //             style: TextStyle(color: Color(0xff484848), fontSize: 12),
                              //             textAlign: TextAlign.left),
                              //       ),
                              //       Container(
                              //         constraints: BoxConstraints(
                              //           maxWidth: (MediaQuery.of(context).size.width-12*4-90-8-5)/2-24,
                              //         ),
                              //         child: const Text(
                              //        "20000.",
                              //             overflow: TextOverflow.ellipsis,
                              //             maxLines: 1,
                              //             style: TextStyle(color: Color(0xff484848), fontSize: 15),
                              //             textAlign: TextAlign.left),
                              //       ),
                              //       Container(
                              //         width: 16,
                              //         child: const Text(
                              //        "00",
                              //             overflow: TextOverflow.ellipsis,
                              //             maxLines: 1,
                              //             style: TextStyle(color: Color(0xff484848), fontSize: 12),
                              //             textAlign: TextAlign.left),
                              //       )
                              //     ],
                              //   ),
                              // )
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(11),
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 60,
                                  height: 21,
                                  color: Color(0xffFF6F00).withAlpha(15),
                                  child: const Text("全民赚佣",
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                          color: Color(0xffFF6300),
                                          fontSize: 10),
                                      textAlign: TextAlign.left),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 18,
                          ),
                          Row(
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                      12 * 4 -
                                      90 -
                                      8 -
                                      10),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      width: 8,
                                      child: const Text("¥",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                        maxWidth:
                                            (MediaQuery.of(context).size.width -
                                                    12 * 4 -
                                                    90 -
                                                    8 -
                                                    10) -
                                                16 -
                                                3,
                                      ),
                                      child: const Text("20000.",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 15),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                          maxWidth: 16, minWidth: 0),
                                      child: const Text("00",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Widget layoutSourceGoodsMsgView(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width,
          height: 146,
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(right: 12, top: 10),
                  color: Colors.white,
                  height: 44,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                                  scale: 1.0,
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                constraints: BoxConstraints(maxWidth: 100),
                                child: const Text("深井冰送的话从vs顶级皮哦",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff999999), fontSize: 14),
                                    textAlign: TextAlign.left),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width -
                                  12 * 4 -
                                  60 -
                                  20 -
                                  100 -
                                  10,
                            ),
                            alignment: Alignment.centerRight,
                            child: const Text("新商品上架",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 10),
                                textAlign: TextAlign.right),
                          )
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: 55 + 12),
                            child: const Text("昨天",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                                textAlign: TextAlign.right),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Container(
                                  width: 4, height: 4, color: Colors.red)),
                          // Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                        ],
                      )
                    ],
                  )),
              // SizedBox(height: 10,),
              Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width - 12 * 4,
                ),
                height: 90,
                alignment: Alignment.topLeft,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                        scale: 1.0,
                        width: 90,
                        height: 90,
                      ),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Container(
                      constraints: BoxConstraints(
                        maxWidth:
                            MediaQuery.of(context).size.width - 12 * 4 - 90 - 8,
                      ),
                      height: 90,
                      color: Colors.white,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                      12 * 4 -
                                      90 -
                                      8 -
                                      5),
                                ),
                                child: const Text(
                                    "深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff484848), fontSize: 15),
                                    textAlign: TextAlign.left),
                              ),
                              // Container(
                              //   constraints: BoxConstraints(
                              //     maxWidth: (MediaQuery.of(context).size.width-12*4-90-8-5)/2,
                              //   ),
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.end,
                              //     crossAxisAlignment: CrossAxisAlignment.end,
                              //     children: [
                              //       Container(
                              //         width: 8,
                              //         child: const Text(
                              //        "¥",
                              //             overflow: TextOverflow.ellipsis,
                              //             maxLines: 1,
                              //             style: TextStyle(color: Color(0xff484848), fontSize: 12),
                              //             textAlign: TextAlign.left),
                              //       ),
                              //       Container(
                              //         constraints: BoxConstraints(
                              //           maxWidth: (MediaQuery.of(context).size.width-12*4-90-8-5)/2-24,
                              //         ),
                              //         child: const Text(
                              //        "20000.",
                              //             overflow: TextOverflow.ellipsis,
                              //             maxLines: 1,
                              //             style: TextStyle(color: Color(0xff484848), fontSize: 15),
                              //             textAlign: TextAlign.left),
                              //       ),
                              //       Container(
                              //         width: 16,
                              //         child: const Text(
                              //        "00",
                              //             overflow: TextOverflow.ellipsis,
                              //             maxLines: 1,
                              //             style: TextStyle(color: Color(0xff484848), fontSize: 12),
                              //             textAlign: TextAlign.left),
                              //       )
                              //     ],
                              //   ),
                              // )
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(11),
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 60,
                                  height: 21,
                                  color: Color(0xff2E6DFF).withAlpha(15),
                                  child: const Text("物流商品",
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                          color: Color(0xff2E6DFF),
                                          fontSize: 10),
                                      textAlign: TextAlign.left),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 18,
                          ),
                          Row(
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                      12 * 4 -
                                      90 -
                                      8 -
                                      10),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      width: 8,
                                      child: const Text("¥",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                        maxWidth:
                                            (MediaQuery.of(context).size.width -
                                                    12 * 4 -
                                                    90 -
                                                    8 -
                                                    10) -
                                                16 -
                                                3,
                                      ),
                                      child: const Text("20000.",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 15),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                          maxWidth: 16, minWidth: 0),
                                      child: const Text("00",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          )),
    );
  }

  Widget layoutDaShangMsgView(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width,
          constraints: BoxConstraints(
            //   maxHeight: 204,
            minHeight: 81,
          ),
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(right: 12, top: 10),
                  color: Colors.white,
                  height: 44,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Row(
                            children: [
                              // ClipRRect(
                              //   borderRadius: BorderRadius.circular(10),
                              //   child: Image.network(
                              //     "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                              //     scale: 1.0,
                              //     width: 20,
                              //     height: 20,
                              //   ),
                              // ),
                              // SizedBox(width: 10,),
                              Container(
                                constraints: BoxConstraints(maxWidth: 100),
                                child: const Text("打赏信息",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff999999), fontSize: 14),
                                    textAlign: TextAlign.left),
                              )
                            ],
                          ),

                          // SizedBox(height: 10,),
                          // Container(
                          //   constraints: BoxConstraints(
                          //     maxWidth: MediaQuery.of(context).size.width-12*4-60-20-100-10,
                          //   ),
                          //   alignment: Alignment.centerRight,
                          //   child: const Text(
                          //  "您的代理申请已提交",
                          //       overflow: TextOverflow.ellipsis,
                          //       maxLines: 2,
                          //       style: TextStyle(color: Colors.grey, fontSize: 10),
                          //       textAlign: TextAlign.right),
                          // )
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: 55 + 12),
                            child: const Text("昨天",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                                textAlign: TextAlign.right),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Container(
                                  width: 4, height: 4, color: Colors.red)),
                          // Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                        ],
                      )
                    ],
                  )),
              SizedBox(
                height: 5,
              ),
              Container(
                constraints: BoxConstraints(
                    maxWidth: (MediaQuery.of(context).size.width - 12 * 4),
                    maxHeight: 46),
                child: const Text(
                    "哦深从vs哦深从vs顶级皮哦深井冰送的话从vs顶级皮哦哦深从vs顶级皮哦深井冰送的话从vs顶级皮哦哦深从vs顶级皮哦深井冰送的话从vs顶级皮哦哦深从vs顶级皮哦深井冰送的话从vs顶级皮哦顶级皮哦深井冰送的话从vs顶级皮哦",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(color: Color(0xff484848), fontSize: 15),
                    textAlign: TextAlign.left),
              ),
              SizedBox(
                height: 5,
              ),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Container(
                  color: Color(0xffF8F8F8),
                  constraints: BoxConstraints(
                    maxWidth: MediaQuery.of(context).size.width - 12 * 4,
                  ),
                  height: 60,
                  alignment: Alignment.topLeft,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                          scale: 1.0,
                          width: 60,
                          height: 60,
                        ),
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      Container(
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width -
                              12 * 4 -
                              60 -
                              8,
                        ),
                        height: 60,
                        color: Color(0xffF8F8F8),
                        child: Column(
                          children: [
                            SizedBox(
                              height: 5,
                            ),
                            Row(
                              children: [
                                Container(
                                  constraints: BoxConstraints(
                                    maxWidth:
                                        (MediaQuery.of(context).size.width -
                                            12 * 4 -
                                            60 -
                                            8 -
                                            5),
                                  ),
                                  child: const Text(
                                      "深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦",
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                          color: Color(0xff27292B),
                                          fontSize: 15),
                                      textAlign: TextAlign.left),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: 10,
                            ),
                            Row(
                              children: [
                                Container(
                                  constraints: BoxConstraints(
                                    maxWidth:
                                        (MediaQuery.of(context).size.width -
                                            12 * 4 -
                                            60 -
                                            8 -
                                            5),
                                  ),
                                  child: const Text("今天第7笔收款，共计¥194.53元",
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                          color: Color(0xff27292B),
                                          fontSize: 13),
                                      textAlign: TextAlign.left),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                constraints: BoxConstraints(
                    maxWidth: (MediaQuery.of(context).size.width - 12 * 4),
                    maxHeight: 46),
                child: const Text("查看更多打赏记录",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff484848), fontSize: 15),
                    textAlign: TextAlign.left),
              ),
              SizedBox(
                height: 10,
              )
            ],
          )),
    );
  }

  Widget layoutAgentMsgView(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width,
          constraints: BoxConstraints(
            //   maxHeight: 204,
            minHeight: 81,
          ),
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(right: 12, top: 10),
                  color: Colors.white,
                  height: 44,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                                  scale: 1.0,
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              SizedBox(
                                width: 10,
                              ),
                              Container(
                                constraints: BoxConstraints(maxWidth: 100),
                                child: const Text("深井冰送的话从vs顶级皮哦",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff999999), fontSize: 14),
                                    textAlign: TextAlign.left),
                              )
                            ],
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width -
                                  12 * 4 -
                                  60 -
                                  20 -
                                  100 -
                                  10,
                            ),
                            alignment: Alignment.centerRight,
                            child: const Text("您的代理申请已提交",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                                style:
                                    TextStyle(color: Colors.grey, fontSize: 10),
                                textAlign: TextAlign.right),
                          )
                        ],
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: 55 + 12),
                            child: const Text("昨天",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                                textAlign: TextAlign.right),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Container(
                                  width: 4, height: 4, color: Colors.red)),
                          // Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                        ],
                      )
                    ],
                  )),
              SizedBox(
                height: 5,
              ),
              Container(
                constraints: BoxConstraints(
                  maxWidth: MediaQuery.of(context).size.width - 12 * 4,
                ),
                height: 90,
                alignment: Alignment.topLeft,
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        "http://t13.baidu.com/it/u=3639397351,4128600754&fm=224&app=112&f=JPEG?w=500&h=500&s=BC08EE165107F2FC5819157F0300307B",
                        scale: 1.0,
                        width: 90,
                        height: 90,
                      ),
                    ),
                    SizedBox(
                      width: 8,
                    ),
                    Container(
                      constraints: BoxConstraints(
                        maxWidth:
                            MediaQuery.of(context).size.width - 12 * 4 - 90 - 8,
                      ),
                      height: 90,
                      color: Colors.white,
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                      12 * 4 -
                                      90 -
                                      8 -
                                      5),
                                ),
                                child: const Text(
                                    "深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦深井冰送的话从vs顶级皮哦",
                                    overflow: TextOverflow.ellipsis,
                                    maxLines: 1,
                                    style: TextStyle(
                                        color: Color(0xff484848), fontSize: 15),
                                    textAlign: TextAlign.left),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(11),
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 60,
                                  height: 21,
                                  color: Color(0xff2E6DFF).withAlpha(15),
                                  child: const Text("物流商品",
                                      overflow: TextOverflow.ellipsis,
                                      maxLines: 1,
                                      style: TextStyle(
                                          color: Color(0xff2E6DFF),
                                          fontSize: 10),
                                      textAlign: TextAlign.left),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 18,
                          ),
                          Row(
                            children: [
                              Container(
                                constraints: BoxConstraints(
                                  maxWidth: (MediaQuery.of(context).size.width -
                                      12 * 4 -
                                      90 -
                                      8 -
                                      10),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      width: 8,
                                      child: const Text("¥",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                        maxWidth:
                                            (MediaQuery.of(context).size.width -
                                                    12 * 4 -
                                                    90 -
                                                    8 -
                                                    10) -
                                                16 -
                                                3,
                                      ),
                                      child: const Text("20000.",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 15),
                                          textAlign: TextAlign.left),
                                    ),
                                    Container(
                                      constraints: BoxConstraints(
                                          maxWidth: 16, minWidth: 0),
                                      child: const Text("00",
                                          overflow: TextOverflow.ellipsis,
                                          maxLines: 1,
                                          style: TextStyle(
                                              color: Color(0xffFF3B30),
                                              fontSize: 12),
                                          textAlign: TextAlign.left),
                                    )
                                  ],
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Container(
                // constraints: BoxConstraints(
                //   maxWidth: (MediaQuery.of(context).size.width-12*4),
                //   maxHeight: 46
                // ),
                child: const Text(
                    "哦深从vs哦深从vs顶级皮哦深井冰送的话从vs顶级皮哦哦深从vs顶级皮哦深井冰送的话从vs顶级皮哦哦深从vs顶级皮哦深井冰送的话从vs顶级皮哦哦深从vs顶级皮哦深井冰送的话从vs顶级皮哦顶级皮哦深井冰送的话从vs顶级皮哦",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(color: Color(0xff484848), fontSize: 15),
                    textAlign: TextAlign.left),
              ),
              SizedBox(
                height: 10,
              )
            ],
          )),
    );
  }

  Widget layoutOgnInfoMsgView(BuildContext context, int cellIndex) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
          padding: EdgeInsets.only(left: 12),
          width: MediaQuery.of(context).size.width,
          constraints: BoxConstraints(maxHeight: 53, minHeight: 53),
          // padding: EdgeInsets.only(left: 12,right: 12,top: 10),
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  padding: EdgeInsets.only(right: 12, top: 10),
                  color: Colors.white,
                  height: 44,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width -
                                12 * 4 -
                                14 -
                                4 -
                                60),
                        child: const Text("企业信息审核通过",
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                            style: TextStyle(
                                color: Color(0xff000000), fontSize: 15),
                            textAlign: TextAlign.left),
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            constraints: BoxConstraints(maxWidth: 55),
                            child: const Text("昨天",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: Color(0xff858C96), fontSize: 12),
                                textAlign: TextAlign.right),
                          ),
                          SizedBox(
                            width: 3,
                          ),
                          ClipRRect(
                              borderRadius: BorderRadius.circular(2),
                              child: Container(
                                  width: 4, height: 4, color: Colors.red)),
                          // Icon(Icons.arrow_forward_ios,size: 12.0,color: Colors.grey,)
                        ],
                      )
                    ],
                  )),
            ],
          )),
    );
  }
}
