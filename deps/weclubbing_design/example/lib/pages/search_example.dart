import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/search/search.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSearchExample)
class SearchExample extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("search 搜索"),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            getTitle("基础样式"),
            DSSearch(
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
            ),
            DSSearch(
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
              showClear: true,
            ),
            getTitle("居中样式"),
            DSSearch(
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
              textAlign: TextAlign.center,
              showClear: true,
            ),
            getTitle("自定义样式"),
            DSSearch(
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
              rightIcon: const Icon(
                Icons.crop_free,
                size: 24,
              ),
            ),
            DSSearch(
              ahead: const [
                Icon(
                  Icons.arrow_back_ios,
                  size: 24,
                  color: Colors.black,
                )
              ],
              actions: const [
                Text(
                  "搜索",
                  style: TextStyle(fontSize: 16),
                )
              ],
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
              showClear: true,
            ),
            DSSearch(
              ahead: const [
                Icon(
                  Icons.arrow_back_ios,
                  size: 24,
                  color: Colors.black,
                )
              ],
              actions: const [Icon(Icons.clear_all_outlined)],
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
            ),
            DSSearch(
              title: "页面标题",
              actions: const [
                Icon(Icons.cloud),
                SizedBox(
                  width: 5,
                ),
                Icon(Icons.open_in_new),
              ],
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
            ),
            DSSearch(
              ahead: const [Icon(Icons.clear_all_outlined)],
              actions: [
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.all(Radius.circular(2.5))),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 3),
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.all(Radius.circular(2.5))),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 3),
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.all(Radius.circular(2.5))),
                ),
              ],
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
            ),
            DSSearch(
              ahead: const [Icon(Icons.clear_all_outlined)],
              actions: [
                Container(
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.all(Radius.circular(2.5))),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 3),
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.all(Radius.circular(2.5))),
                ),
                Container(
                  margin: const EdgeInsets.only(left: 3),
                  width: 5,
                  height: 5,
                  decoration: const BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.all(Radius.circular(2.5))),
                ),
              ],
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
            ),
            DSSearch(
              ahead: const [
                Text(
                  "南宁",
                ),
                Icon(Icons.arrow_drop_down)
              ],
              actions: const [Icon(Icons.clear_all_outlined)],
              showIcon: true,
              placeholder: "广西掌胜科技集团有限公司",
            ),
          ],
        ),
      ),
    );
  }

  Widget getTitle(String title) {
    return Container(
      height: 45,
      padding: const EdgeInsets.only(left: 20),
      child: Row(
        children: const [
          Text(
            "基础样式",
          )
        ],
      ),
    );
  }
}
