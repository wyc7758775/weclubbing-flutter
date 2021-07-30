import 'package:com_weclubbing_vicpalm/commons/dc/dc.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:com_weclubbing_vicpalm/routes/user/bindings/collection_binding.dart';
import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

@GetXRouteGetPage(name: UserPageKeys.collectionPage, binding: CollectionBinding)

/// 我的收藏
class Collection extends StatelessWidget {
  ///
  const Collection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PageWidget(
        body: Column(
      children: [
        // getTab(),
        Expanded(
          child: MediaQuery.removePadding(
            removeTop: true,
            removeBottom: true,
            context: context,
            child: ListView.builder(
              itemBuilder: (BuildContext context, int index) {
                return Container(
                  margin: const EdgeInsets.only(top: 10, left: 12, right: 12),
                  padding: const EdgeInsets.only(left: 10, right: 10, top: 12),
                  decoration: BoxDecoration(
                    color: DSColors.white,
                    borderRadius: const BorderRadius.all(
                      Radius.circular(12),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.all(
                              Radius.circular(6),
                            ),
                            child: Image.network(
                              "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
                              width: 80,
                              height: 80,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ),
                          Expanded(
                              child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: DSText(
                                      data: "我是商品名称",
                                      style: TextStyle(
                                          fontSize: 14, color: DSColors.black),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  DSText(
                                    data: "￥",
                                    style: TextStyle(
                                        fontSize: 8,
                                        color: DSColors.color_FF6300),
                                  ),
                                  DSText(
                                    data: "1280.00",
                                    style: TextStyle(
                                        fontSize: 14,
                                        color: DSColors.color_FF6300),
                                  ),
                                ],
                              ),
                            ],
                          ))
                        ],
                      ),
                      Container(
                        margin: const EdgeInsets.only(top: 15),
                        height: 35,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            DSText(
                              data: "四海乾隆酒业港口总店   2021-07-30",
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                );
              },
            ),
          ),
        )
      ],
    ));
  }
}
