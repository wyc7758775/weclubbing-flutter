import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// create by 韦斌 on 2021/8/2 11:19
/// 说明: 海报名片
class PlacardCommodityItem extends StatelessWidget {
  /// 构造函数
  const PlacardCommodityItem({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Image.network(
              CardCommon.imgUrlOne,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.only(
                left: 10,
              ),
              height: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSText(
                    data: "商品标商品标商品标商品标商品标商品标商品标商品标商品标",
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                  ),
                  Row(
                    children: [
                      Flexible(
                        child: DSText(
                          data: "¥ 3688",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: DSColors.red,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 7,
                        ),
                        child: DSText(
                          data: "858人已购",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: DSColors.color_9E,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: DSColors.blue,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: DSText(
                              data: "到店",
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 5),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(3),
                            ),
                            child: DSText(
                              data: "到店",
                              style: TextStyle(
                                color: DSColors.white,
                                fontSize: 10,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.shopping_cart_outlined,
                        color: DSColors.blue,
                        size: 22,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
