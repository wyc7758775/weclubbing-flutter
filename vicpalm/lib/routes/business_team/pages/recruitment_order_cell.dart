import 'package:com_weclubbing_vicpalm/routes/business_team/models/business_team_order_list_entity.dart';
import 'package:flutter/material.dart';

class RecruitmentOrderCell extends StatelessWidget {
  final BusinessTeamOrderListList model;
  const RecruitmentOrderCell({Key? key, required this.model}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      padding: EdgeInsets.only(left: 12, right: 12),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
              children: [
                model != null && model.productUrl != null
                    ? Image.network(
                        model.productUrl.toString(),
                        width: 40,
                        height: 40,
                        fit: BoxFit.fill,
                      )
                    : Image.asset(
                        'assets/images/channel_check_in_process_bg.png',
                        width: 40,
                        height: 40,
                        fit: BoxFit.fill,
                      ),
                SizedBox(
                  width: 5,
                ),
                Text(
                    model != null && model.productName != null
                        ? model.productName.toString()
                        : "商品名称",
                    maxLines: 1,
                    style: TextStyle(color: Color(0xff999999), fontSize: 12),
                    textAlign: TextAlign.left)
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(
                model != null && model.totalPrice != null
                    ? (int.parse(model.totalPrice.toString()) / 100).toString()
                    : "0.0",
                maxLines: 1,
                style: TextStyle(color: Color(0xff999999), fontSize: 12),
                textAlign: TextAlign.center),
          ),
          Expanded(
            flex: 1,
            child: Text(
                model != null && model.num != null ? model.num.toString() : "0",
                maxLines: 1,
                style: TextStyle(color: Color(0xff999999), fontSize: 12),
                textAlign: TextAlign.center),
          ),
          Expanded(
            flex: 1,
            child: Text(
                model != null && model.brokerage != null
                    ? (int.parse(model.brokerage.toString()) / 100).toString()
                    : "0.0",
                maxLines: 1,
                style: TextStyle(color: Color(0xff999999), fontSize: 12),
                textAlign: TextAlign.center),
          ),
        ],
      ),
    );
  }
}
