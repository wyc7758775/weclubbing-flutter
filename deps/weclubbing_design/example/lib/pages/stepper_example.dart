import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/stepper/stepper.dart';
import 'package:weclubbing_design_example/constants/page_keys.dart';

///Radio示例样式
mixin StepperExampleStyles {}

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetStepperExample)
class StepperExample extends GetView<dynamic> with StepperExampleStyles {
  GlobalKey<DSStepperState> _globalKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    Row();
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('stepper 步进器'),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        color: const Color.fromARGB(255, 241, 242, 245),
        child: Column(
          children: [
            const DSText(data: '基础用法', textScaleFactor: 1.5),
            DSStepper(),
            const SizedBox(
              height: 10,
            ),
            const DSText(data: '+-号颜色大小', textScaleFactor: 1.5),
            DSStepper(
              width: 100,
              height: 30,
              min: -3,
              max: 3,
              labelColor: Colors.red,
              unLabelColor: Colors.lightGreenAccent,
            ),
            const DSText(data: '禁止输入', textScaleFactor: 1.5),
            DSStepper(
              width: 130,
              height: 40,
              disableInput: false,
            ),
            const DSText(data: '限制输入范围+-3,自定义越界提示', textScaleFactor: 1.5),
            DSStepper(
              disableInput: false,
              width: 130,
              height: 40,
              max: 3,
              min: -3,
              maxMsg: '最大值',
              labelColor: Colors.red,
              unLabelColor: Colors.green,
            ),
            const DSText(data: '自定义初始值', textScaleFactor: 1.5),
            DSStepper(
              value: 5,
            ),
            const DSText(data: '步长设置', textScaleFactor: 1.5),
            DSStepper(
              step: 2,
            ),
            const DSText(data: '禁用状态', textScaleFactor: 1.5),
            DSStepper(
              disable: false,
            ),
            const DSText(data: '异步变更', textScaleFactor: 1.5),
            DSStepper(
              key: _globalKey,
              minus: () {
                showDialog<Null>(
                    context: context,
                    builder: (BuildContext context) {
                      return const DSLoading();
                    });
                Future.delayed(const Duration(seconds: 2), () {
                  Navigator.pop(context);
                  _globalKey.currentState!.minus();
                });
              },
              plus: () {
                // DSPopup.show(child: DSLoading());
                showDialog<Null>(
                    context: context,
                    builder: (BuildContext context) {
                      return const DSLoading();
                    });
                Future.delayed(const Duration(seconds: 2), () {
                  Navigator.pop(context);
                  _globalKey.currentState!.plus();
                });
              },
            ),
            const DSText(data: '主题测试', textScaleFactor: 1.5),
            DSStepper(
                // theme: DSStepperTheme.defaults(),
                ),
          ],
        ),
      ),
    );
  }
}
