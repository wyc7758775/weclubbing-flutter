import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/card/bindings/operating_point_bindings.dart';
import 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';
import 'package:extended_sliver/extended_sliver.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_easyrefresh/easy_refresh.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

export 'package:com_weclubbing_vicpalm/routes/card/bindings/operating_point_bindings.dart';
export 'package:com_weclubbing_vicpalm/routes/card/constants/page_keys.dart';

/// create by 韦斌 on 2021/7/21 14:33
/// 说明: 经营点
@GetXRouteGetPage(
    name: CardPageKeys.operatingPoint, binding: OperatingPointBinding)
class OperatingPointPage extends StatefulWidget {
  @override
  _OperatingPointPageState createState() => _OperatingPointPageState();
}

class _OperatingPointPageState extends State<OperatingPointPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: EasyRefresh(
        onRefresh: () async {},
        child: CustomScrollView(
          slivers: [
            // ExtendedSliverAppbar(
            //   toolBarColor: Colors.white,
            //   isOpacityFadeWithTitle: false,
            //   // isOpacityFadeWithToolbar: false,
            //   title: const Text(
            //     '名片详情',
            //     style: TextStyle(color: Colors.black),
            //   ),
            //   leading: const BackButton(
            //     color: Colors.black,
            //   ),
            //   background: Container(
            //     width: MediaQuery.of(context).size.width,
            //     height: 200,
            //     decoration: const BoxDecoration(
            //       gradient: LinearGradient(
            //         begin: Alignment.topRight,
            //         end: Alignment.bottomRight,
            //         colors: [
            //           Color(0xFF2E6DFF),
            //           Color(0xFF5ABDFF),
            //         ],
            //       ),
            //     ),
            //   ),
            //   actions: const Padding(
            //     padding: EdgeInsets.all(10.0),
            //     child: Icon(
            //       Icons.menu,
            //       color: Colors.black,
            //     ),
            //   ),
            //   // onBuild: () {},
            // ),
            DSSliverNavBar(
              showSafeArea: true,
              titleText: '数据统计',
              background: Container(
                width: double.infinity,
                height: 200,
                color: Colors.blue,
              ),
              actions: [
                GestureDetector(
                  onTap: () {
                    print('print 14:55: }');
                  },
                  child: const Icon(Icons.menu),
                ),
                const SizedBox(
                  width: 16,
                ),
              ],
              toolbarInactiveTextColor: Colors.white,
              toolbarActiveTextColor: Colors.black,
              toolbarInactiveIconColor: Colors.white,
              toolbarActiveIconColor: Colors.black,
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (content, index) {
                  return Container(
                    height: 85,
                    alignment: Alignment.center,
                    color: Colors.primaries[index % Colors.primaries.length],
                    child: Text(
                      '$index',
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  );
                },
                childCount: 25,
              ),
            )
          ],
        ),
      ),
    );
  }
}
