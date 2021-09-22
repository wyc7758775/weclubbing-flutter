
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';

import 'package:com_weclubbing_vicpalm/routes/user/constants/page_keys.dart';

import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';


@GetXRouteGetPage(
    name: UserPageKeys.corporateRankings)

///运费模板页
// ignore: must_be_immutable
class CorporateRanKings  extends StatelessWidget{
  CorporateRanKings({Key? key}) : super(key: key);


  @override
  void initState() {

  }

  void dispose() {

    dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body:Container(
        decoration:const BoxDecoration(
          borderRadius: BorderRadius.horizontal(left: Radius.circular(15),right: Radius.circular(15)),

          color: Colors.blue,
        ),
        margin:  const EdgeInsets.only(top: 150),
        child: Column(
          children: [
              Container(
                margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
                decoration:const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                    color: Colors.white
                ),
                height: 100,
                child: Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.fromLTRB(15, 0, 0,0),
                      width: 75,
                      height: 75,
                      decoration:const BoxDecoration(

                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                          color: Colors.black87
                      ),
                   child:Padding(
                   padding: const EdgeInsets.fromLTRB(0, 0, 35, 55),
                   child: Container(
                     color: Colors.blue,
                     width: 40,
                     height: 18,
                   ),
                    ),
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(15, 0, 0,0),
                      width: 200,
                      height: 75,
                      decoration:const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(8.0)),
                          color: Colors.black87
                      ),
                   child: Column(
                     children: [
                       Row(
                         children: [
                           Container(
                             color: Colors.blue,
                             height: 20,
                           ),
                         ],
                       ),
                       Container(
                         margin: const EdgeInsets.fromLTRB(0, 18, 0,0),
                         color: Colors.blue,
                         height: 12,
                       ),
                       Container(
                         margin: const EdgeInsets.fromLTRB(0, 10, 0,0),
                         color: Colors.blue,
                         height: 12,
                       )
                     ],
                   ),
                    )
                  ],
                ),
              ),
            Container(
              margin: const EdgeInsets.fromLTRB(20, 10, 20, 0),
              decoration:const BoxDecoration(
                  borderRadius: BorderRadius.all(Radius.circular(8.0)),
                  color: Colors.white
              ),
              height: 100,
              // width: 330,

            ),
          ],

        ),
        // decoration: BoxDecoration(
        //
        // ),
      )
    );

  }




  }

