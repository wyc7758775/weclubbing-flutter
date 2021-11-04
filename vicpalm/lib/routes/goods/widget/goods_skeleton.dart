import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/shimmer.dart';
import 'package:flutter/material.dart';

import 'goods_header.dart';

/// 骨架屏
class GoodsSkeleton extends StatelessWidget {
  ///
  const GoodsSkeleton({required this.goodsCode});

  ///
  final String goodsCode;

  @override
  Widget build(BuildContext context) {
    return Container();
    /*
    return CustomScrollView(
      slivers: [
        SliverPersistentHeader(
          pinned: true,
          delegate: GoodsHeader(
              minHeight: MediaQuery.of(context).padding.top + 50,
              maxHeight: MediaQuery.of(context).size.width,
              goodsCode: goodsCode),
        ),
        SliverToBoxAdapter(
          child: getSkeleton(),
        ),
      ],
    );

     */
  }

  ///
  Widget getSkeleton() {
    return Shimmer.fromColors(
      baseColor: DSColors.color_D8,
      highlightColor: Colors.white,
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            getTemp1(),
            getTemp2(),
            getTemp1(),
            getTemp2(),
            getTemp1(),
            getTemp2(),
          ],
        ),
      ),
    );
  }

  ///
  Widget getTemp1() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 100,
              height: 20,
              color: Colors.white,
            ),
            Container(
              width: 100,
              height: 20,
              color: Colors.white,
            ),
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          children: [
            Expanded(
                child: Container(
              height: 20,
              color: Colors.white,
            ))
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 100,
              height: 20,
              color: Colors.white,
            ),
            Container(
              width: 100,
              height: 20,
              color: Colors.white,
            ),
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        Container(
          width: 100,
          height: 10,
          color: Colors.white,
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          children: [
            Container(
              width: 40,
              height: 20,
              color: Colors.white,
            ),
            const SizedBox(
              width: 20,
            ),
            Container(
              width: 120,
              height: 20,
              color: Colors.white,
            ),
            const Expanded(
                child: SizedBox(
              height: 10,
            )),
            Container(
              width: 40,
              height: 20,
              color: Colors.white,
            ),
          ],
        ),
      ],
    );
  }

  ///
  Widget getTemp2() {
    return Container(
      margin: const EdgeInsets.only(top: 10, bottom: 10),
      child: Column(
        children: [
          Container(
            height: 20,
            width: 120,
            color: Colors.white,
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 10,
                  color: Colors.white,
                ),
              )
            ],
          ),
          const SizedBox(
            height: 4,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 10,
                  color: Colors.white,
                ),
              )
            ],
          ),
          const SizedBox(
            height: 4,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 10,
                  color: Colors.white,
                ),
              )
            ],
          ),
          const SizedBox(
            height: 4,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 10,
                  color: Colors.white,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
