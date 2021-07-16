import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont_icons.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';

/// 商品详情
class GoodsDetails extends StatefulWidget {
  ///
  const GoodsDetails({Key? key, required this.goodsId}) : super(key: key);

  /// 商品ID
  final int goodsId;

  @override
  _GoodsDetailsState createState() => _GoodsDetailsState();
}

class _GoodsDetailsState extends State<GoodsDetails> {
  final _goodsController = Get.put(GoodsInfoController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(child: CustomScrollView(
            controller: _goodsController.scrollController,
            slivers: [
              SliverPersistentHeader(
                pinned: true,
                delegate: GoodsHeader(
                  minHeight: MediaQuery.of(context).padding.top + 50,
                  maxHeight: MediaQuery.of(context).size.width,
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  key: _goodsController.key1,
                  child: Column(
                    children: [
                      getGoodsMessage(),
                      getGoodsIntroduce(),
                      getGoodsImages(),
                    ],
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Container(
                  key: _goodsController.key2,
                  height: 1200,
                  color: Colors.blue,
                  child: Column(
                    children: [
                      getGoodsAttr(),
                      getAddress(),
                      getRemark(),
                      getPay(),
                    ],
                  ),
                ),
              )
            ],
          ),),
          getAction(),
        ],
      ),
    );
  }

  Widget getGoodsMessage(){
    return Container();
  }
  Widget getGoodsIntroduce(){
    return Container();
  }
  Widget getGoodsImages(){
    return Container();
  }
  Widget getGoodsAttr(){
    return Container();
  }
  Widget getAddress(){
    return Container();
  }
  Widget getRemark(){
    return Container();
  }
  Widget getPay(){
    return Container();
  }
  Widget getAction(){
    return Obx((){
      if(_goodsController.isEnd) {
        return Container();
      } else {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          margin: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
          height: 48,
          child: Row(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSIcon(icon: Iconfont.iconCompany,color: DSColors.color_9E,),
                          const SizedBox(height: 2,),
                          DSText(data: "企业",style: TextStyle(color: DSColors.color_9E,fontSize: 10),)
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSIcon(icon: Iconfont.iconContact,color: DSColors.color_9E,),
                          const SizedBox(height: 2,),
                          DSText(data: "联系",style: TextStyle(color: DSColors.color_9E,fontSize: 10),)
                        ],
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DSIcon(icon: Iconfont.iconCollect,color: DSColors.color_9E,),
                          const SizedBox(height: 2,),
                          DSText(data: "收藏",style: TextStyle(color: DSColors.color_9E,fontSize: 10),)
                        ],
                      ),
                    ],
                  ),
                ),),
              // SizedBox(width: 37,),
              Expanded(child: Container()),
              Expanded(
                  flex: 3,
                  child: SizedBox(
                    height: 36,
                    child: Row(children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(topLeft: Radius.circular(18),bottomLeft: Radius.circular(18)),
                            color: DSColors.primaryColor.withOpacity(0.5),
                          ),
                          child: Center(child: DSText(data: "加入购物车",style: TextStyle(color: DSColors.white,fontSize: 13),),),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(topRight: Radius.circular(18),bottomRight: Radius.circular(18)),
                            color: DSColors.primaryColor,
                          ),
                          child: Center(child: DSText(data: "立即购买",style: TextStyle(color: DSColors.white,fontSize: 13),),),
                        ),
                      )
                    ],),
                  ))
            ],
          ),
        );
      }
    });
  }

}

///
class GoodsHeader extends SliverPersistentHeaderDelegate {
  /// 控制器
  final _goodsController = Get.put(GoodsInfoController());

  /// 最小高度
  final double minHeight;

  /// 最大高度
  final double maxHeight;

  ///
  GoodsHeader({required this.minHeight, required this.maxHeight});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double opacity = shrinkOffset / (maxHeight - 50) >= 1
        ? 1
        : shrinkOffset / (maxHeight - 50);
    return Container(
      color: Colors.white,
      alignment: Alignment.center,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (shrinkOffset <=
              maxHeight - 100)
            getSwiper(context, shrinkOffset),
          getNav(context, opacity),
          getTabBar(context, opacity),
        ],
      ),
    );
  } // 头部展示

  /// 商品轮播
  Widget getSwiper(BuildContext context, double shrinkOffset) {
    final List<String> images = [
      "http://n.sinaimg.cn/sinacn20190510s/87/w1080h607/20190510/0017-hwsffzc3790152.jpg",
      "http://img3.100bt.com/upload/ttq/20131130/1385814977414_middle.jpg"
    ];
    return Opacity(
      opacity: 1 - shrinkOffset / maxHeight,
      child: DSSwipe(
        styles: DSSwipeStyles(
          containerStyles: DSSwipeContainerStyles(
            height: 650,
          ),
          indicatorStyles: DSSwipeIndicatorStyles(
            width: 4,
            height: 4,
          ),
        ),
        children: images.asMap().keys.map((index) {
          final String url = images[index];
          return Image.network(
            url,
            height: MediaQuery.of(context).size.width,
            fit: BoxFit.cover,
            scale: 1 - index / 10,
          );
        }).toList(),
      ),
    );
  }

  /// 导航
  Widget getNav(BuildContext context, double opacity) {
    return Positioned(
      top: MediaQuery.of(context).padding.top,
      left: 0,
      right: 0,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            DSTouchable(
              onPress: () {
                Get.back<dynamic>();
              },
              child: Container(
                margin: const EdgeInsets.only(left: 12),
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                    borderRadius: const BorderRadius.all(Radius.circular(50)),
                    color: opacity == 1
                        ? DSColors.white
                        : DSColors.black.withOpacity(0.5)),
                child: Icon(
                  Icons.keyboard_arrow_left,
                  size: 30,
                  color: opacity == 1 ? DSColors.black : DSColors.white,
                ),
              ),
            ),
            Row(
              children: [
                Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                      color: opacity == 1
                          ? DSColors.white
                          : DSColors.black.withOpacity(0.5)),
                  child: Icon(
                    Icons.shopping_cart_outlined,
                    size: 20,
                    color: opacity == 1 ? DSColors.black : DSColors.white,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 10, right: 12),
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                      borderRadius: const BorderRadius.all(Radius.circular(50)),
                      color: opacity == 1
                          ? DSColors.white
                          : DSColors.black.withOpacity(0.5)),
                  child: Icon(
                    Icons.share,
                    size: 20,
                    color: opacity == 1 ? DSColors.black : DSColors.white,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  /// 标题栏tabBar
  Widget getTabBar(BuildContext context, double opacity) {
    return Obx(() {
      final List<String> titles = ["商品", "详情", "购买"];

      final List<Widget> list = [];

      for (int i = 0; i < titles.length; i++) {
        list.add(DSTouchable(
          onPress: () {
            _goodsController.currentIndex = i;
          },
          child: Column(
            children: [
              DSText(
                data: titles[i],
                style: TextStyle(
                    fontSize: 18,
                    color: _goodsController.currentIndex == i
                        ? DSColors.color_27292B
                        : DSColors.color_858C96,
                    fontWeight: FontWeight.bold),
              ),
              if (_goodsController.currentIndex == i)
                Container(
                  height: 4,
                  width: 24,
                  margin: const EdgeInsets.only(top: 2),
                  decoration: BoxDecoration(
                    color: DSColors.primaryColor,
                    borderRadius: const BorderRadius.all(Radius.circular(2)),
                  ),
                )
            ],
          ),
        ));
      }

      return Positioned(
        top: MediaQuery.of(context).padding.top,
        child: Opacity(
          opacity: opacity,
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                list[0],
                const SizedBox(
                  width: 24,
                ),
                list[1],
                const SizedBox(
                  width: 24,
                ),
                list[2],
              ],
            ),
          ),
        ),
      );
    });
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) => true;
}
