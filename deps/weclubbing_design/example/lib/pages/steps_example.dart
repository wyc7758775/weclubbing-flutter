import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/steps/steps.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetStepsExample)
class StepsExample extends GetView<dynamic> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "步骤条",
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("基础用法"),
            Container(
              height: 80,
              child: DSSteps(
                itemCount: 5,
                active: 2,
                // isScrollable: false,
                position: DSStepsPosition.end,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Text(
                        "步骤${index + 1}",
                      ),
                      Text(
                        "步骤${index + 1}",
                      )
                    ],
                  );
                },
              ),
            ),
            const Text(
              "自定义样式",
            ),
            Container(
              height: 80,
              child: DSSteps(
                itemCount: 5,
                active: 2,
                isScrollable: true,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Text(
                        "步骤${index + 1}",
                      ),
                      Text(
                        "步骤${index + 1}",
                      )
                    ],
                  );
                },
              ),
            ),
            const Text(
              "竖向步骤条",
            ),
            Column(
              children: [
                DSSteps(
                  itemCount: 6,
                  active: 4,
                  isScrollable: true,
                  direction: DSStepsDirection.vertical,
                  align: DSStepsAlign.end,
                  // position: DSStepsPosition.end,
                  unFinishView: const Icon(
                    Icons.ac_unit,
                    size: 15,
                  ),
                  finishView: const Icon(
                    Icons.airplanemode_active,
                    size: 15,
                    color: Colors.blue,
                  ),
                  activeView: const Icon(
                    Icons.home_outlined,
                    size: 20,
                    color: Colors.blue,
                  ),
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "城市物流状态${index + 1}",
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            "2020-03-30 19:0${index}",
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
