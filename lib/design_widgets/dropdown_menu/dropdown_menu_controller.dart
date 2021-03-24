
import 'package:flutter/material.dart';
import 'package:get/get.dart';

enum DropDownType { current, another }
///下拉菜单控制类
class DSDropdownMenuController extends ChangeNotifier {

  double? dropDownHeaderHeight;

  double? headerHeight;

  double? positionY;

  int menuIndex = 0;

  bool isShow = false;

  bool isShowHideAnimation = false;

  DropDownType? dropDownType;

  void show(int index) {
    isShow = true;
    menuIndex = index;
    notifyListeners();
  }

  void hide({bool isShowHideAnimation = true}) {
    this.isShowHideAnimation = isShowHideAnimation;
    isShow = false;
    notifyListeners();
  }

}
