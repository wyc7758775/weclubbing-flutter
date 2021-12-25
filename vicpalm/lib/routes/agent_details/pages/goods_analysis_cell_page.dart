import 'package:flutter/material.dart';

class GoodsAnalysisCell extends StatelessWidget {
  final String image;
  final String title;
  final String orderCount;
  final String amount;
  final String shareCount;
  const GoodsAnalysisCell(
      {Key? key,
      required this.image,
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
            flex: 3,
            child: Row(
              children: [
                Image.asset(
                  'assets/images/ic_launcher_ios.jpg',
                  width: 38,
                  height: 38,
                ),
                SizedBox(width: 8),
                Container(
                  constraints: BoxConstraints(
                    maxWidth:
                        MediaQuery.of(context).size.width - 48 - 60 * 3 - 46,
                  ),
                  child: Text(title,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                      style: TextStyle(color: Color(0xff27292B), fontSize: 12),
                      textAlign: TextAlign.left),
                )
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(orderCount,
                maxLines: 1,
                style: TextStyle(color: Color(0xff27292B), fontSize: 12),
                textAlign: TextAlign.center),
          ),
          Expanded(
            flex: 1,
            child: Text(amount,
                maxLines: 1,
                style: TextStyle(color: Color(0xff27292B), fontSize: 12),
                textAlign: TextAlign.center),
          ),
          Expanded(
            flex: 1,
            child: Text(shareCount,
                maxLines: 1,
                style: TextStyle(color: Color(0xff27292B), fontSize: 12),
                textAlign: TextAlign.center),
          )
        ],
      ),
    );
  }
}
