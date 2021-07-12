
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/styles/colors.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/widget/page_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/search/search.dart';


class Search extends GetView<dynamic>{

  @override
  Widget build(BuildContext context) {

    return PageWidget(
    appBarColor: DSColors.white,
    title: DSSearch(
      ahead: [
        DSTouchable(
          onPress: (){

          },
          child: Container(
            width: 60,
            child: Row(
              children: [
                Flexible(child: DSText(data:"南宁")),
                const Icon(Icons.keyboard_arrow_down,size: 20,)
              ],
            ),
          ),
        ),
      ],
      actions: [
        DSTouchable(child: Container(width: 50,child: Center(child: DSText(data:"取消"),),))
      ],
    ),
    body: SafeArea(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: SingleChildScrollView(
          child: Column(

          ),
        ),
      ),
    ));

  }

}