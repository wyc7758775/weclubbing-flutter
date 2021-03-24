
import 'package:flutter/material.dart';
import 'package:get/get.dart';

///下拉菜单控制类
class DSDropdownMenuController extends GetxController {

  bool _isShow = false;

  bool get isShow => _isShow;

  double _showHeight = 0;


  double get showHeight => _showHeight;

  set showHeight(double value) {
    _showHeight = value;
  }

  void change() {
    _isShow = !_isShow;
    update();
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }
}
