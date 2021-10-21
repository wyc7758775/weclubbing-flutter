import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

export 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

@GetXRouteGetPage(name: UserPageKeys.enterpriseVideoList)

///
class EnterpriseVideoList extends StatelessWidget {
  /// 数据

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: Stack(
        children: [
          Container(height: 200, color: Color.fromRGBO(15, 28, 60, 1)),
          Positioned(
            top: 80,
            left: 5,
            child: Row(
              children: [
                Container(
                  height: 60,
                  width: 365,
                  //color: Colors.amberAccent,
                  child: Row(
                    children: [
                      Container(
                        margin: EdgeInsets.only(left: 5),
                        width: 60,
                        height: 60,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8)),
                          color: Colors.black,
                        ),
                      ),
                      Expanded(
                          child: Container(
                              margin: EdgeInsets.fromLTRB(3, 0, 0, 0),
                              height: 20,
                              child: const Text(
                                "阿萨啊大三噶有限公司撒旦阿萨阿萨阿斯蒂阿斯蒂阿萨",
                                style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                    overflow: TextOverflow.ellipsis),
                              ))),
                      TextButton(
                        onPressed: () {},
                        child: Container(
                          margin: EdgeInsets.only(right: 6),
                          height: 25,
                          width: 70,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(24)),
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Color.fromRGBO(88, 184, 253, 50),
                                Color.fromRGBO(48, 114, 255, 1),
                              ],
                            ),
                          ),
                          child: Center(
                            child: Text(
                              "查看企业",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                // fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.horizontal(
                    left: Radius.circular(15), right: Radius.circular(15)),
                color: Color.fromARGB(252, 247, 246, 252)),
            margin: const EdgeInsets.only(top: 145),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 6,
                  mainAxisSpacing: 8,
                  childAspectRatio: 0.8),
              itemCount: 20,
              itemBuilder: (BuildContext context, int index) {
                return Container(color: Colors.blue, width: 100, height: 180);
              },
            ),
          ),
        ],
      ),
    );
  }
}
