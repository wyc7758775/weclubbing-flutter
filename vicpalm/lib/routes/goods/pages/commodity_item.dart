import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/stepper/stepper.dart';

///购物车item
class CommodityItem extends StatefulWidget {
  ///item ID
  final int itemId;

  ///商品数量
  final int count;

  /// 点击事件
  final Function(Map<int, Map<int, bool>>?)? select;

  ///是否全选
  final bool? isSelect;

  ///

  ///构造
  const CommodityItem({
    Key? key,
    required this.count,
    required this.itemId,
    required this.select,
    required this.isSelect,
  }) : super(key: key);

  @override
  _CommodityItem createState() => _CommodityItem();
}

class _CommodityItem extends State<CommodityItem> {
  final map = <int, bool>{};
  @override
  void initState() {
    // TODO: implement initState

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    for (int i = 0; i < widget.count; i++) {
      if (widget.isSelect!) {
        map[i] = true;
      } else {
        map[i] = false;
      }
    }
    int id = widget.itemId;
    print('init map $id $map');
    return ListView.builder(
      shrinkWrap: true, //解决高度问题
      physics: const NeverScrollableScrollPhysics(), //禁止滑动
      itemCount: widget.count,
      itemBuilder: (BuildContext context, int index) {
        return Container(
            height: 120,
            constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width - 20),
            child: Column(
              children: [
                Row(
                  children: [
                    SizedBox(
                      width: 50,
                      child: DSCheckbox(
                        value: map[index]!,
                        onChanged: (a) {
                          print('map $map');
                          map[index] = a!;
                          print('map add  $map');
                          final p = <int, Map<int, bool>>{};
                          p[widget.itemId] = map;
                          widget.select!(p);
                          // setState(() {});
                        },
                      ),
                    ),
                    Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius:
                            BorderRadius.circular(20), //实现圆形图片的方式一：   有些麻烦
                        image: const DecorationImage(
                            image: NetworkImage(
                                "https://www.itying.com/images/flutter/2.png"),
                            fit: BoxFit.cover //铺满全屏
                            ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(0, 0, 20, 8),
                              child: const Text('标题标题标题asdadad标题标题标题',
                                  overflow: TextOverflow.ellipsis),
                            ),
                            const DSText(
                              data: '标签',
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const DSText(
                                  data: '价格',
                                ),
                                DSStepper(
                                  min: 1,
                                  width: 90,
                                  height: 25,
                                  minMsg: '最小购买数量为1',
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const DSText(
                                  data: '价格',
                                ),
                                Container(
                                  width: 10,
                                ),
                                const DSText(
                                  data: '标签',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  height: index == widget.count - 1 ? 0 : 1,
                  width: MediaQuery.of(context).size.width - 50,
                  color: Colors.black12,
                  margin: const EdgeInsets.fromLTRB(0, 7, 0, 0),
                )
              ],
            ));
      },
    );
  }
}
