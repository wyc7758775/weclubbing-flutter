


import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 直播商品组件
class LiveGoodsView extends StatelessWidget {
  ///
  const LiveGoodsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const String url =
        "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg";

    return ClipRRect(
      borderRadius: const BorderRadius.all(Radius.circular(8)),
      child: Stack(
        children: [
          Container(
            color: Colors.blue,
            child: Column(
              children: [
                Expanded(
                  child: Image.network(
                    url,
                    fit: BoxFit.fitHeight,
                  ),
                )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.only(left: 6, bottom: 6, top: 8),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                          color: DSColors.black6),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 2, horizontal: 5),
                            decoration: BoxDecoration(
                              borderRadius:
                              const BorderRadius.all(Radius.circular(10)),
                              color: DSColors.red,
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.camera),
                                DSText(
                                  data: "直播中",
                                  style: TextStyle(
                                      color: DSColors.white, fontSize: 10),
                                )
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                vertical: 2, horizontal: 5),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.fire_extinguisher,
                                ),
                                DSText(
                                  data: "61",
                                  style: TextStyle(
                                      color: DSColors.white, fontSize: 10),
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    Container()
                  ],
                ),
                Expanded(child: Container()),
                Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                          child: DSText(
                            data: "掌创人生App演练",
                            style: TextStyle(fontSize: 12, color: DSColors.white),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )),
                      const Icon(Icons.whatshot),
                    ],
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(Radius.circular(10)),
                        border: Border.all(color: DSColors.white),
                      ),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(8)),
                        child: Image.network(
                          url,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Expanded(
                        child: DSText(
                          data: "掌胜科技商学院",
                          style: TextStyle(fontSize: 12, color: DSColors.white),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        )),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}