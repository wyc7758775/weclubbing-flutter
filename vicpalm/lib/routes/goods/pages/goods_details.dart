import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';

/// 商品详情
class GoodsDetails extends StatefulWidget {

  ///
  const GoodsDetails({Key? key,required this.goodsId}) : super(key: key);

  /// 商品ID
  final int goodsId;

  @override
  _GoodsDetailsState createState() => _GoodsDetailsState();
}

class _GoodsDetailsState extends State<GoodsDetails> {
  @override
  Widget build(BuildContext context) {
    return PageWidget(
        body: NestedScrollView(
      headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
        return <Widget>[
          SliverAppBar(
            leading: Container(
              width: 30,height: 30,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(15)),
                color: DSColors.black.withOpacity(0.5),
              ),
              child: Icon(Icons.keyboard_arrow_left,color: DSColors.white,),
            ),
            actions: [
              Container(
                width: 30,height: 30,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(15)),
                  color: DSColors.black.withOpacity(0.5),
                ),
                child: Icon(Icons.shopping_cart_outlined,color: DSColors.white,),
              ),
              Container(
                margin: const EdgeInsets.only(left: 10),
                width: 30,height: 30,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.all(Radius.circular(15)),
                  color: DSColors.black.withOpacity(0.5),
                ),
                child: Icon(Icons.share,color: DSColors.white,),
              ),
            ],
            expandedHeight: MediaQuery.of(context).size.width,
            floating: false,
            pinned: true,
            snap: false,
          ),
        ];
      },
      body: Container(),
    ));
  }
}
