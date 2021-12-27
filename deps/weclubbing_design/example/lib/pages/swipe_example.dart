import 'package:flutter/material.dart';
import 'package:weclubbing_design/widgets/swipe/swipe.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_styles.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_container_styles.dart';
import 'package:weclubbing_design/widgets/swipe/swipe_indicator_styles.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSwipeExample)
class SwipeExample extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return SwipeExampleState();
  }
}

class SwipeExampleState extends State<SwipeExample> {
  int index = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Swipe轮播"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("基础用法"),
            DSSwipe(
              styles: DSSwipeStyles(
                containerStyles: DSSwipeContainerStyles(
                  width: MediaQuery.of(context).size.width,
                  height: 220,
                ),
                indicatorStyles: DSSwipeIndicatorStyles(),
              ),
              children: [
                Container(
                  width: 100,
                  height: 100,
                  color: Colors.orange,
                  child: const Center(
                    child: Text("1"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.black26,
                  child: const Center(
                    child: Text("2"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.black38,
                  child: const Center(
                    child: Text("3"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.black45,
                  child: const Center(
                    child: Text("4"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.black54,
                  child: const Center(
                    child: Text("5"),
                  ),
                ),
              ],
            ),
            const Text("滑动图片"),
            DSSwipe(
              styles: DSSwipeStyles(
                containerStyles: DSSwipeContainerStyles(),
                indicatorStyles: DSSwipeIndicatorStyles(),
              ),
              children: [
                Image.network(
                    "https://images.tmtpost.com/uploads/images/2019/05/20190515105802283.jpg"),
                Image.network(
                    "https://inews.gtimg.com/newsapp_match/0/8386734743/0.jpg"),
                Image.network(
                    "https://s.glen.cn/Upload/r1/054101015C8C827D8B6C068C230A8725.jpg"),
              ],
            ),
            const Text("监听change事件"),
            DSSwipe(
              styles: DSSwipeStyles(
                containerStyles: DSSwipeContainerStyles(),
                indicatorStyles: DSSwipeIndicatorStyles(),
              ),
              autoPlay: false,
              onChange: (index) {
                print('print 11:14: ${index}');
              },
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[100],
                  child: const Text("1"),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[200],
                  child: const Text("2"),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[300],
                  child: const Text("3"),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[400],
                  child: const Text("4"),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[500],
                  child: const Text("5"),
                ),
              ],
            ),
            Container(
              child: const Text("纵向滚动"),
            ),
            DSSwipe(
              styles: DSSwipeStyles(
                containerStyles: DSSwipeContainerStyles(),
                indicatorStyles: DSSwipeIndicatorStyles(),
              ),
              scrollDirection: Axis.vertical,
              indicatorPosition: Alignment.centerLeft,
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[100],
                  child: const Center(
                    child: Text("1"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[200],
                  child: const Center(
                    child: Text("2"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[300],
                  child: const Center(
                    child: Text("3"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[400],
                  child: const Center(
                    child: Text("4"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[500],
                  child: const Center(
                    child: Text("5"),
                  ),
                ),
              ],
            ),
            Container(
              child: const Text("自定义指示器样式"),
            ),
            DSSwipe(
              styles: DSSwipeStyles(
                containerStyles: DSSwipeContainerStyles(),
                indicatorStyles: DSSwipeIndicatorStyles(),
              ),
              scrollDirection: Axis.vertical,
              indicatorPosition: Alignment.bottomRight,
              indicator: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(.2),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text("$index/5"),
              ),
              onChange: (index) {
                this.index = index;
                setState(() {});
              },
              children: [
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[100],
                  child: const Center(
                    child: Text("1"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[200],
                  child: const Center(
                    child: Text("2"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[300],
                  child: const Center(
                    child: Text("3"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[400],
                  child: const Center(
                    child: Text("4"),
                  ),
                ),
                Container(
                  width: MediaQuery.of(context).size.width,
                  height: 150,
                  color: Colors.blue[500],
                  child: const Center(
                    child: Text("5"),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
