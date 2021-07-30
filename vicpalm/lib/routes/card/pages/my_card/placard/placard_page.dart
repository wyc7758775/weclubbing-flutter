import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/card/widget/card_common.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/text/text.dart';

/// create by 韦斌 on 2021/7/30 14:24
/// 说明: 海报名片详情页
@GetXRouteGetPage(name: CardPageKeys.placard)
class PlacardPage extends StatefulWidget {
  const PlacardPage({Key? key}) : super(key: key);

  @override
  _PlacardPageState createState() => _PlacardPageState();
}

class _PlacardPageState extends State<PlacardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("海报名片"),
      ),
      body: Row(
        children: [
          Flexible(
            child: Container(
              height: 30,
              child: Flow(
                clipBehavior: Clip.none,
                delegate: SimpleFlowDelegate(),
                children: List.generate(
                  7,
                  (index) {
                    if (index == 6) {
                      return Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: DSColors.color_9E,
                          border: Border.all(
                            color: DSColors.white,
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Icon(
                          Icons.more_horiz,
                          color: DSColors.white,
                        ),
                      );
                    }
                    return Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: DSColors.white,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(100),
                        child: Image.network(
                          CardCommon.imgUrlTwo,
                          width: 26,
                          height: 26,
                          fit: BoxFit.cover,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
          Container(
            child: Text("已有6565人浏览"),
          ),
        ],
      ),
    );
  }
}

class SimpleFlowDelegate extends FlowDelegate {
  @override
  void paintChildren(FlowPaintingContext context) {
    for (int i = 0; i < context.childCount; ++i) {
      context.paintChild(
        i,
        transform: Matrix4.translationValues(i * 20.0, 0, 0),
      );
    }
  }

  @override
  bool shouldRepaint(SimpleFlowDelegate oldDelegate) {
    return false;
  }
}
