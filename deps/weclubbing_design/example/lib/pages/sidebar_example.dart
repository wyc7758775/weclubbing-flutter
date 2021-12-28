import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/sidebar/sidebar.dart';

import '../constants/page_keys.dart';

export '../constants/page_keys.dart';

@GetXRouteGetPage(name: DesignWidgetExamplePageKeys.designWidgetSidebarExample)
class SidebarExample extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    // TODO: implement createState
    return SidebarExampleState();
  }
}

class SidebarExampleState extends State<SidebarExample> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final _content = <Widget>[
      Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const DSButton(
            text: 'item.length必须等于content.length',
          ),
          Container(
            width: 200,
            height: 200,
            color: Colors.blue,
          )
        ],
      ),
      Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const DSButton(
            text: 'dasdsad',
          ),
          Container(
            width: 100,
            height: 100,
            color: Colors.blue,
          )
        ],
      ),
      Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const DSButton(
            text: 'dasdsad',
          ),
          Container(
            width: 100,
            height: 100,
            color: Colors.blue,
          ),
        ],
      ),
      Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const DSButton(
            text: 'dasdsad',
          ),
          Container(
            width: 100,
            height: 100,
            color: Colors.blue,
          )
        ],
      ),
      Column(
        // mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const DSButton(
            text: 'dasdsad',
          ),
          Container(
            width: 100,
            height: 100,
            color: Colors.blue,
          )
        ],
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sidebar 侧边导航'),
      ),
      body: Column(
        children: [
          Expanded(
            child: DSSidebar(
              items: List<String>.generate(5, (i) => 'menu $i'),
              active: 1,
              // selectedColor: Colors.black,
              // unSelectColor: Colors.grey,
              // menuHeight: 100,
              content: _content,
              change: (a) {
                print('a=$a');
              },
            ),
          ),
        ],
      ),
    );
  }
}
