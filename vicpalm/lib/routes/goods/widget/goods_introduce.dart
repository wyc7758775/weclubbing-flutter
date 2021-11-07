import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

///
class GoodsIntroduce extends StatelessWidget {
  ///
  const GoodsIntroduce({Key? key, required this.goods}) : super(key: key);

  ///
  final GetGoodsInfoResponseData goods;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      color: DSColors.white,
      padding: const EdgeInsets.only(top: 15, bottom: 8, left: 12, right: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "商品详情",
                style: TextStyle(
                    fontSize: 15,
                    color: DSColors.black3,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if ((goods.description ?? "").isNotEmpty)
            Text(
              goods.description ?? "",
              style:
                  TextStyle(fontSize: 15, color: DSColors.black3, height: 1.5),
            ),
        ],
      ),
    );
  }
}
