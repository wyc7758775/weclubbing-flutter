import 'package:flutter/material.dart';

class CustomerRecordCell extends StatelessWidget {
  final String type;
  final String title;
  final String orderCount;
  final String amount;
  final String shareCount;
  const CustomerRecordCell(
      {Key? key,
      required this.type,
      required this.title,
      required this.orderCount,
      required this.amount,
      required this.shareCount})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.only(left: 12, right: 12),
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Text(type,
                maxLines: 1,
                style: TextStyle(color: Color(0xff858C96), fontSize: 12),
                textAlign: TextAlign.center),
          ),
          SizedBox(
            width: 4,
          ),
          Expanded(
            flex: 3,
            child: Row(
              children: [
                Container(
                  constraints: BoxConstraints(
                    maxWidth:
                        MediaQuery.of(context).size.width - 48 - 60 * 3 - 46,
                  ),
                  child: Text(
                    title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(color: Color(0xff858C96), fontSize: 12),
                    textAlign: TextAlign.left,
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            width: 4,
          ),
          Expanded(
            flex: 2,
            child: Text(orderCount,
                maxLines: 1,
                style: TextStyle(color: Color(0xff858C96), fontSize: 12),
                textAlign: TextAlign.center),
          ),
          SizedBox(
            width: 4,
          ),
          Expanded(
            flex: 1,
            child: Text(amount,
                maxLines: 1,
                style: TextStyle(color: Color(0xff858C96), fontSize: 12),
                textAlign: TextAlign.center),
          ),
          //   Expanded(
          //   flex:1,
          //   child: Text(
          //       data: shareCount,
          //       maxLines: 1,
          //       style: TextStyle(color: Color(0xff858C96), fontSize: 12),
          //       textAlign: TextAlign.center),
          // )
        ],
      ),
    );
  }
}
