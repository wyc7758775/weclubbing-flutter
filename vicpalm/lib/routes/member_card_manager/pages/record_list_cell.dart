import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/balance_record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

class RecordListCell extends StatelessWidget {
  final int index;
  final bool balanceModel;
  final dynamic model;

  const RecordListCell(
      {Key? key,
      required this.index,
      required this.balanceModel,
      required this.model})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: MediaQuery.of(context).size.width - 24,
      height: 57,
      child: Expanded(
        child: Stack(
          children: [
            // Positioned(child: Image.asset(this.index==0?"assets/images/hb1.png":this.index==1?"assets/images/hb2.png":this.index==2?"assets/images/hb3.png":this.index==3?"assets/images/hb4.png":this.index==4?"assets/images/hb5.png":"assets/images/hb6.png",fit: BoxFit.fill,),top: 0,left: 0,right: 0,bottom: 0,),
            Positioned(
              top: 0,
              left: 0,
              bottom: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Row(
                    children: [
                      SizedBox(
                        width: 12,
                      ),
                      ClipRRect(
                          borderRadius: BorderRadius.circular(24),
                          child: Image.network(
                            balanceModel == true
                                ? (model as BalanceRecordListListValue)
                                            .headImg !=
                                        null
                                    ? (model as BalanceRecordListListValue)
                                        .headImg
                                        .toString()
                                    : "https://img2.baidu.com/it/u=1994450751,2233169298&fm=26&fmt=auto"
                                : (model as RecordListHistoryPageForClientValue)
                                    .iconUrl
                                    .toString(),
                            width: 28,
                            height: 28,
                          )),
                      SizedBox(
                        width: 10,
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            // color: Colors.yellow,
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width -
                                  24 -
                                  28 -
                                  24 -
                                  60,
                              maxHeight: 78,
                            ),
                            child: Text(
                                balanceModel == true
                                    ? (model as BalanceRecordListListValue)
                                                .remark !=
                                            null
                                        ? (model as BalanceRecordListListValue)
                                            .remark
                                            .toString()
                                        : ""
                                    : (model
                                            as RecordListHistoryPageForClientValue)
                                        .remarks
                                        .toString(),
                                overflow: TextOverflow.clip,
                                maxLines: 1,
                                style: TextStyle(
                                  color: Color(0xff37424D), //设置字体颜色
                                  fontSize: 12, //设置字体大小
                                )),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Container(
                            constraints: BoxConstraints(
                              maxWidth: MediaQuery.of(context).size.width -
                                  24 -
                                  24 -
                                  60 -
                                  28,
                              maxHeight: 78,
                            ),
                            child: Text(
                                balanceModel == true
                                    ? (model as BalanceRecordListListValue)
                                                .time !=
                                            null
                                        ? (model as BalanceRecordListListValue)
                                            .time
                                            .toString()
                                        : ""
                                    : (model
                                            as RecordListHistoryPageForClientValue)
                                        .createdTime
                                        .toString(),
                                overflow: TextOverflow.clip,
                                maxLines: 1,
                                style: TextStyle(
                                  color: Color(0xffa0a0a0), //设置字体颜色
                                  fontSize: 11, //设置字体大小
                                )),
                          )
                        ],
                      ),
                      SizedBox(
                        width: 10,
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        // color: Colors.red,
                        alignment: Alignment.centerRight,
                        // constraints:BoxConstraints(
                        //   maxWidth: 50,
                        //   maxHeight:78,
                        // ),
                        width: 60,
                        child: Text(
                            (balanceModel == true
                                    ? (model as BalanceRecordListListValue)
                                                .amount !=
                                            null
                                        ? ((model as BalanceRecordListListValue)
                                                    .amount!
                                                    .toInt() >=
                                                0
                                            ? "+"
                                            : "-")
                                        : ""
                                    : (model as RecordListHistoryPageForClientValue)
                                                .value!
                                                .toInt() >=
                                            0
                                        ? "+"
                                        : "-") +
                                (balanceModel == true
                                    ? (model as BalanceRecordListListValue)
                                        .amount
                                        .toString()
                                    : (model
                                            as RecordListHistoryPageForClientValue)
                                        .valueStr
                                        .toString()),
                            textAlign: TextAlign.right,
                            overflow: TextOverflow.clip,
                            maxLines: 1,
                            style: TextStyle(
                              color: Color(0xff37424D), //设置字体颜色
                              fontSize: 16, //设置字体大小
                            )),
                      ),
                      SizedBox(
                        width: 12,
                      )
                    ],
                  )
                ],
              ),
            ),
            Positioned(
              child: Container(
                color: Color(0xfff6f6f6),
                height: 1,
              ),
              left: 52,
              right: 32,
              bottom: 0,
            ),
          ],
        ),
      ),
    );
  }
}
