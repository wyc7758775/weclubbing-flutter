import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox.dart';
import 'package:weclubbing_design/widgets/checkbox/checkbox_group.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

///
@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetCheckboxExample)
class CheckBoxExample extends StatefulWidget {
  ///
  const CheckBoxExample({Key? key}) : super(key: key);

  @override
  _CheckBoxExampleState createState() => _CheckBoxExampleState();
}

class _CheckBoxExampleState extends State<CheckBoxExample> {
  bool checkBoxValueA = true;
  bool checkBoxValueB = false;
  bool checkBoxValueC = true;

  List<bool> temp = [
    false,
    false,
    false,
    false,
    false,
    false,
    false,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("checkBox 复选框"),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  DSCheckbox(
                    value: checkBoxValueA,
                    padding:
                        const EdgeInsets.symmetric(vertical: 2, horizontal: 12),
                    onChanged: (value) {
                      print('print 19:15: ${value}');
                      checkBoxValueA = value!;
                    },
                    title: const Text(
                      "这是默认的",
                      softWrap: true,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 3,
                    ),
                    // direction: CheckBoxDirection.right,
                    mainAxisSize: MainAxisSize.min,
                    // isDisable: true,
                    disableView: const Icon(
                      Icons.check_box_outlined,
                      color: Colors.red,
                    ),
                    activeView: const Icon(
                      Icons.done_all,
                      color: Color(0xFF2E6DFF),
                    ),
                    unActiveView: const Icon(
                      Icons.close,
                    ),
                  ),
                  DSCheckbox(
                    value: checkBoxValueA,
                    onChanged: (value) {
                      checkBoxValueA = value!;
                    },
                    title: const Text(
                      "icon在左边icon在左边icon在左边icon在左边icon在左边",
                      overflow: TextOverflow.ellipsis,
                    ),
                    labelDirection: CheckerLabelDirection.right,
                  ),
                  Text("多选框组"),
                  DSCheckboxGroup(
                    // direction: Axis.horizontal,
                    onChanged: (value) {
                      print('print 16:54: ${value}');
                    },
                    checkList: temp,
                    max: 3,
                    children: [
                      DSCheckbox(
                        // mainAxisSize: MainAxisSize.min,
                        title: Text("复选框复选框"),
                        labelDirection: CheckerLabelDirection.right,
                        mainAxisSize: MainAxisSize.min,
                        // activeView: const Icon(
                        //   Icons.center_focus_strong,
                        //   color: Colors.red,
                        // ),
                        // isDisable: true,
                      ),
                      DSCheckbox(
                        mainAxisSize: MainAxisSize.min,
                        title: Text("复选框啦啦啦啦"),
                      ),
                      DSCheckbox(
                        mainAxisSize: MainAxisSize.min,
                        title: Text("复选框复选框"),
                      ),
                      DSCheckbox(
                        mainAxisSize: MainAxisSize.min,
                        title: Text("复选框"),
                      ),
                      DSCheckbox(
                        mainAxisSize: MainAxisSize.max,
                        title: Text("复选框"),
                      ),
                      DSCheckbox(
                        // mainAxisSize: MainAxisSize.min,
                        title: Text("复选框"),
                      ),
                      DSCheckbox(
                        // mainAxisSize: MainAxisSize.min,
                        title: Text("复选框"),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
