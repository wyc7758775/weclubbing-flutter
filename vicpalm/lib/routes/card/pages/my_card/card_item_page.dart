import 'package:flutter/material.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

class shareListType {
  late final String icon;

  late final String text;
}

/// 名片-item
class CardItemPage extends StatelessWidget {
  /// 构造函数
  CardItemPage({
    Key? key,
    this.shareList,
    this.isMask = false,
    this.isFail = false,
    this.onOpenMask,
    this.onCloseMask,
    this.onDataAnalysis,
    this.onOperatingPoint,
    this.onFail,
    this.onItem,
  }) : super(key: key);

  /// 分享列表
  List<shareListType>? shareList;

  /// 是否显示遮罩层
  bool? isMask;

  /// 是否失效
  bool? isFail;

  /// 打开遮罩
  Function? onOpenMask;

  /// 关闭遮罩层
  Function? onCloseMask;

  /// 数据分析
  Function(int? value)? onDataAnalysis;

  /// 经营点
  Function()? onOperatingPoint;

  /// 失效点击事件
  Function()? onFail;

  /// item点击事件
  Function? onItem;

  /// 数据分析
  Widget dataAnalysisVIew() {
    Color color = Color(0xFF605239);
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
        horizontal: 16,
      ),
      decoration: const BoxDecoration(
        color: Colors.black12,
      ),
      child: Row(
        children: [
          Expanded(
            child: Row(
              children: const [
                Icon(
                  Icons.add_circle_outline,
                  size: 14,
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  "数据分析",
                  style: TextStyle(
                    fontSize: 11,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                ),
              ],
            ),
          ),
          Container(
            width: 1,
            height: 16,
            color: color,
          ),
          Expanded(
            flex: 2,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.all(
                      Radius.circular(20),
                    ),
                    color: Colors.white.withOpacity(0.2),
                  ),
                  child: Text(
                    '总部店铺',
                    style: TextStyle(
                      fontSize: 11,
                      color: color,
                    ),
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Row(
                  children: const [
                    Text(
                      "公司经营点:7",
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 14,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    Color color = Color(0xFF605239);

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 12,
      ),
      // decoration: BoxDecoration(
      //   color: Colors.orange,
      //   borderRadius: BorderRadius.circular(12),
      // ),
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: NetworkImage(
                    'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fn.sinaimg.cn%2Fsinacn10104%2F209%2Fw1080h729%2F20190818%2F5ffc-ichcymw6092344.jpg&refer=http%3A%2F%2Fn.sinaimg.cn&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1628751484&t=92690adf7b36e1be653d20e405bc74aa',
                  ),
                  fit: BoxFit.cover,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Stack(
                          children: [
                            Container(
                              height: 64,
                              width: 64,
                              decoration: BoxDecoration(
                                image: const DecorationImage(
                                  image: NetworkImage(
                                    'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl-2.jpg',
                                  ),
                                  fit: BoxFit.cover,
                                ),
                                border: Border.all(
                                  color: color,
                                  width: 2,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                            ),
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(8),
                                ),
                              ),
                              alignment: Alignment.center,
                              child: const Text(
                                "旗舰",
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          width: 12,
                        ),
                        Expanded(
                          child: Container(
                            height: 64,
                            // color: Colors.orange,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "广西掌胜科技集团有限公司广西掌胜科技集团有限公司广西掌胜科技集团有限公司广西掌胜科技集团有限公司",
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: color,
                                        ),
                                      ),
                                    ),
                                    DSTouchable(
                                      onPress: () {
                                        if (onOpenMask != null) {
                                          onOpenMask!();
                                        }
                                      },
                                      child: Icon(
                                        Icons.more_vert,
                                        color: color,
                                      ),
                                    ),
                                  ],
                                ),
                                Text(
                                  "李小明·事业合伙人事业合伙人事业合伙人事业合伙人",
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: color,
                                  ),
                                ),
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        "事业合伙人事业合伙人事业合伙人事业合伙人事业合伙人事业合伙人",
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: color,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(20),
                                        ),
                                        color: Colors.white.withOpacity(0.2),
                                      ),
                                      child: Text(
                                        '我的团队88人我的团队88人',
                                        style: TextStyle(
                                          fontSize: 10,
                                          color: color,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  dataAnalysisVIew(),
                ],
              ),
            ),
            if (isMask!)
              Positioned(
                top: 0,
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  color: Colors.black.withOpacity(0.5),
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: Center(
                    child: GridView.builder(
                      shrinkWrap: true,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        crossAxisSpacing: 20,
                        mainAxisSpacing: 5,
                        childAspectRatio: 1.5,
                      ),
                      itemBuilder: (BuildContext context, int index) {
                        return index.isEven
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.add_circle_outline,
                                    color: Colors.white,
                                  ),
                                  Text(
                                    '名片商城',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              )
                            : Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Icon(
                                    Icons.add_circle_outline,
                                    color: Colors.white,
                                  ),
                                  Text(
                                    '名片',
                                    style: TextStyle(
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              );
                      },
                      itemCount: 4,
                    ),
                  ),
                ),
              ),
            if (isMask!)
              Positioned(
                right: 10,
                top: 10,
                child: DSTouchable(
                  onPress: () {
                    if (onCloseMask != null) {
                      onCloseMask!();
                    }
                  },
                  child: const Icon(
                    Icons.close,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
