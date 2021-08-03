import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/icon/icon.dart';

import 'company_header.dart';

/// 骨架屏
class CompanySkeleton extends StatelessWidget {
  ///
  const CompanySkeleton();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: DSColors.color_D8,
      highlightColor: Colors.white,
      child: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 50 + MediaQuery.of(context).padding.top,
              padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top, left: 6),
              child: Row(
                children: [
                  DSTouchable(
                    onPress: () {
                      Get.back<dynamic>();
                    },
                    child: Container(
                      margin: const EdgeInsets.only(left: 12),
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(50)),
                          color: DSColors.black.withOpacity(0.5)),
                      child: Icon(
                        Icons.keyboard_arrow_left,
                        size: 30,
                        color: DSColors.white,
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 10),
                    width: 40,
                    height: 40,
                    color: Colors.white,
                  ),
                  Expanded(
                      child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 15,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      Row(
                        children: [
                          Container(
                            height: 10,
                            width: 50,
                            color: Colors.white,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Container(
                            height: 10,
                            width: 50,
                            color: Colors.white,
                          ),
                        ],
                      )
                    ],
                  ))
                ],
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            getSkeleton(),
          ],
        ),
      ),
    );
  }

  ///
  Widget getSkeleton() {
    // return Shimmer.fromColors(
    //   baseColor: DSColors.color_D8,
    //   highlightColor: Colors.white,
    //   child: Container(
    //     padding: const EdgeInsets.all(12),
    //     child: Column(
    //       crossAxisAlignment: CrossAxisAlignment.start,
    //       children: <Widget>[
    //         getTemp1(),
    //         getTemp2(),
    //         getTemp1(),
    //         getTemp2(),
    //         getTemp1(),
    //         getTemp2(),
    //       ],
    //     ),
    //   ),
    // );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        getTemp1(),
        getTemp2(),
        getTemp1(),
        getTemp2(),
        getTemp1(),
        getTemp2(),
      ],
    );
  }

  ///
  Widget getTemp1() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 100,
              height: 20,
              color: Colors.white,
            ),
            Container(
              width: 100,
              height: 20,
              color: Colors.white,
            ),
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          children: [
            Expanded(
                child: Container(
              height: 20,
              color: Colors.white,
            ))
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 100,
              height: 20,
              color: Colors.white,
            ),
            Container(
              width: 100,
              height: 20,
              color: Colors.white,
            ),
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        Container(
          width: 100,
          height: 10,
          color: Colors.white,
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          children: [
            Container(
              width: 40,
              height: 20,
              color: Colors.white,
            ),
            const SizedBox(
              width: 20,
            ),
            Container(
              width: 120,
              height: 20,
              color: Colors.white,
            ),
            const Expanded(
                child: SizedBox(
              height: 10,
            )),
            Container(
              width: 40,
              height: 20,
              color: Colors.white,
            ),
          ],
        ),
      ],
    );
  }

  ///
  Widget getTemp2() {
    return Container(
      margin: const EdgeInsets.only(top: 10, bottom: 10),
      child: Column(
        children: [
          Container(
            height: 20,
            width: 120,
            color: Colors.white,
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 10,
                  color: Colors.white,
                ),
              )
            ],
          ),
          const SizedBox(
            height: 4,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 10,
                  color: Colors.white,
                ),
              )
            ],
          ),
          const SizedBox(
            height: 4,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 10,
                  color: Colors.white,
                ),
              )
            ],
          ),
          const SizedBox(
            height: 4,
          ),
          Row(
            children: [
              Expanded(
                child: Container(
                  height: 10,
                  color: Colors.white,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}
