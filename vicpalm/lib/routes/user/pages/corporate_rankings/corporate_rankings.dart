import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';
import 'package:flutter/material.dart';
import 'package:get_x_route_annotation/get_x_route_annotation.dart';

@GetXRouteGetPage(name: UserPageKeys.corporateRankings)
class CorporateRanKings extends StatelessWidget {
  CorporateRanKings({Key? key}) : super(key: key);

  @override
  void initState() {}

  void dispose() {
    dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.horizontal(
            left: Radius.circular(15), right: Radius.circular(15)),
        color: Colors.blue,
      ),
      margin: const EdgeInsets.only(top: 150),
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8.0)),
                color: Colors.white),
            height: 100,
            child: Row(
              children: [
                Container(
                  margin: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                  width: 75,
                  height: 75,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      color: Colors.black87),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 0, 35, 55),
                    child: Container(
                      color: Colors.blue,
                      width: 40,
                      height: 18,
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(15, 0, 0, 0),
                  width: 200,
                  height: 75,
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      color: Colors.white),
                  child: Column(
                    children: [
                      Container(
                        //color: Colors.blue,
                        height: 20,
                        child: Row(
                          //mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Container(
                                //mainAxisSize: MainAxisSize.min,
                                margin: const EdgeInsets.fromLTRB(5, 0, 0, 0),
                                //color: Colors.amberAccent,
                                height: 20,
                                child: Text(
                                  "广西掌胜科技集团有限公司",
                                  style: const TextStyle(
                                    color: Colors.black87,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            Container(
                              //mainAxisSize: MainAxisSize.min,
                              margin: const EdgeInsets.fromLTRB(5, 0, 0, 0),
                              decoration: BoxDecoration(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(6.0)),
                                gradient: LinearGradient(
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                  colors: [
                                    Colors.cyanAccent,
                                    Colors.blue,
                                  ],
                                ),
                              ),

                              height: 14,
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(5, 1, 5, 0),
                                child: Text(
                                  "手机数码",
                                  style: const TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 18, 0, 0),
                        // color: Colors.blue,
                        height: 12,
                        child: Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(5, 0, 0, 0),
                              // color: Colors.amberAccent,
                              height: 12,
                              //width: 50,
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.whatshot,
                                    size: 10,
                                  ),
                                  Text(
                                    "2154",
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(5, 0, 0, 0),
                              // color: Colors.amberAccent,
                              height: 12,
                              //width: 50,
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.add_location,
                                    size: 10,
                                  ),
                                  Text(
                                    "6565km",
                                    style: const TextStyle(
                                      color: Colors.grey,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 10, 0, 0),
                        //color: Colors.blue,
                        height: 12,
                        child: Row(
                          children: [
                            Container(
                              margin: const EdgeInsets.fromLTRB(5, 0, 0, 0),
                              //color: Colors.amberAccent,
                              height: 12,
                              //width: 50,
                              child: Text(
                                "本地排名1 本地行业排名1",
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(8.0)),
                color: Colors.white),
            height: 100,
            // width: 330,
          ),
        ],
      ),
      // decoration: BoxDecoration(
      //
      // ),
    ));
  }
}
