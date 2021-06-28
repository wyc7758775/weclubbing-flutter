import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetBubbleExample,
)
class PopoverExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: const DSNavBar(titleText: 'Popover 气泡框'),
      body: SingleChildScrollView(
        child: DSBubbleTheme.merge(
          data: const DSBubbleThemeData(
            arrowWidth: 10,
            arrowHeight: 10,
            arrowRadius: 2,
            radius: 5,
            margin: EdgeInsets.all(10),
          ),
          child: Column(
            children: <Widget>[
              const DSBubble(child: DSText(data: '基础用法')),

              ///
              const DSBubble(
                arrow: DSBubbleArrow.leftTop,
                child: DSText(data: '向左居上'),
              ),
              const DSBubble(
                arrow: DSBubbleArrow.leftCenter,
                child: DSText(data: '向左居中'),
              ),
              const DSBubble(
                arrow: DSBubbleArrow.leftBottom,
                child: DSText(data: '向左居下'),
              ),

              ///
              const DSBubble(
                arrow: DSBubbleArrow.rightTop,
                child: DSText(data: '向右居上'),
              ),
              const DSBubble(
                arrow: DSBubbleArrow.rightCenter,
                child: DSText(data: "向右居中"),
              ),
              const DSBubble(
                arrow: DSBubbleArrow.rightBottom,
                child: DSText(data: '向右居下'),
              ),

              ///
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  DSBubble(
                    arrow: DSBubbleArrow.topLeft,
                    child: DSText(data: "向上居左"),
                  ),
                  DSBubble(
                    arrow: DSBubbleArrow.topCenter,
                    child: DSText(data: "向上居中"),
                  ),
                  DSBubble(
                    arrow: DSBubbleArrow.topRight,
                    child: DSText(data: "向上居右"),
                  ),
                ],
              ),

              ///
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  DSBubble(
                    arrow: DSBubbleArrow.bottomLeft,
                    child: DSText(data: "向下居左"),
                  ),
                  DSBubble(
                    arrow: DSBubbleArrow.bottomCenter,
                    child: DSText(data: "向下居中"),
                  ),
                  DSBubble(
                    arrow: DSBubbleArrow.bottomRight,
                    child: DSText(data: "向下居右"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
