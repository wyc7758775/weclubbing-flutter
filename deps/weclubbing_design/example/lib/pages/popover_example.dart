import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(
  name: DesignWidgetExamplePageKeys.designWidgetPopoverExample,
)
class PopoverExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Popover Demo"),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        mainAxisSize: MainAxisSize.max,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              _buildPopoverButton("左上角", "左上角内容"),
              _buildPopoverButton("中间上方", "中间上方内容"),
              _buildPopoverButton("右上角", "右上角内容")
            ],
          ),
          Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                _buildPopoverButton("中间左方", "中间左方内容"),
                _buildPopoverButton("正中间", "正中间内容"),
                _buildPopoverButton("中间左方", "中间左方内容")
              ]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              _buildPopoverButton("左下角", "左下角内容"),
              _buildPopoverButton("中间下方", "中间下方内容"),
              _buildPopoverButton("右下角", "右下角内容")
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPopoverButton(String btnTitle, String bodyMessage) {
    return Padding(
      padding: EdgeInsets.all(20.0),
      child: DSPopoverButton(
        popoverBoxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5.0)],
        child: Container(
          width: 80.0,
          height: 40.0,
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(Radius.circular(5.0)),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5.0)]),
          child: Center(child: Text(btnTitle)),
        ),
        popoverBuilder: (context) {
          // return Text("satatastas");
          return DSPopoverMenuList(
            children: <Widget>[
              DSPopoverMenuItem(
                leading: Icon(Icons.add),
                child: Text("新增"),
              ),
              DSPopoverMenuItem(
                leading: Icon(Icons.edit),
                child: Text("修改"),
              ),
              DSPopoverMenuItem(
                leading: Icon(Icons.delete),
                child: Text("删除"),
              )
            ],
          );
        },
      ),
    );
  }
}
