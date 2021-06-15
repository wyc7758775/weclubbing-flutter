import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetLoadingExample,
)
class LoadingExample extends StatelessWidget {
  ///
  Widget title(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child:
          Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const DSNavBar(
        titleText: 'Loading 加载',
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: DSLoadingTheme(
          data: const DSLoadingThemeData(
            loadingTextColor: Colors.blue,
            loadingTextFontSize: 25,
            loadingSize: 50,
            loadingColor: Colors.blue,
            loadingCircularBackgroundColor: Colors.transparent,
            loadingSpacer: 50,
          ),
          child: Column(
            children: const [
              DSLoading(type: DSLoadingType.circular, text: '加载中...'),
              SizedBox(height: 50),
              DSLoading(text: '加载中...'),
            ],
          ),
        ),
      ),
    );
  }
}
