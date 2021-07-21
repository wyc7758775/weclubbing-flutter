

import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 带视频商品组件
class VideoGoodsView extends StatelessWidget {

  ///
  const VideoGoodsView({Key? key }) : super(key: key);

  // late GetProductListResponseDataList goods;

  @override
  Widget build(BuildContext context) {
    // Map<String,dynamic> map = json.decode(goods.fileJson!) as Map<String,dynamic>;
    //
    const String url = "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg";
    const String name = "dio什么的香水棒棒哒";
    const String price = "888.00";
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        color: DSColors.white,
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12), topRight: Radius.circular(12)),
            child: Image.network(
              url,
              height: 170,
              fit: BoxFit.cover,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                        child: DSText(
                          data: name,
                          style:
                          TextStyle(fontSize: 14, color: DSColors.color_27292B),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ))
                  ],
                ),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    DSText(
                      data: "￥",
                      style:
                      TextStyle(color: DSColors.color_FF6300, fontSize: 14),
                    ),
                    DSText(
                      data: price,
                      style:
                      TextStyle(color: DSColors.color_FF6300, fontSize: 14),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 5),
                      decoration: BoxDecoration(
                          borderRadius:
                          const BorderRadius.all(Radius.circular(20)),
                          color: DSColors.color_2F95FB.withOpacity(0.05)),
                      child: DSText(
                        data: "到店自提",
                        style: TextStyle(
                            color: DSColors.color_2F95FB, fontSize: 10),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 2, horizontal: 5),
                      margin: const EdgeInsets.only(left: 5),
                      decoration: BoxDecoration(
                          borderRadius:
                          const BorderRadius.all(Radius.circular(20)),
                          color: DSColors.color_FF6300.withOpacity(0.05)),
                      child: DSText(
                        data: "全民赚佣",
                        style: TextStyle(
                            color: DSColors.color_FF6300, fontSize: 10),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 6),
                      width: 18,
                      height: 18,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(9)),
                          color: Colors.black),
                    ),
                    Expanded(
                      child: DSText(
                        data: "Dior迪奥官方旗舰店",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: TextStyle(
                            fontSize: 12, color: DSColors.color_858C96),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}