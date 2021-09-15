import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_chatroom_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_request_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/models/get_product_list_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/home/services/home_service.dart';
import 'package:flutter/material.dart';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';

import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_text_font_page.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/pages/sign_in_wechat.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/home/pages/home_tab_iconfont_page.dart';
import 'package:com_weclubbing_vicpalm/routes/card/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/im/pages/home_tab_page.dart';
import 'package:com_weclubbing_vicpalm/routes/user/pages/user_tab_page.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class HomeController extends GetxController with HomeService {
  /// 构造
  HomeController();

  ///
  final homeTabScrollController = ScrollController();

  /// 标签活动下标
  final _currentIndex = 0.obs;

  /// 标签页列表
  final List<Widget> tabBarViewList = [
    const HomeTabPage(),
    const CardHomeTabPage(),
    const IMHomeTabPage(),
    const UserHomeTabPage(),
    const HomeTabIconfontPage(),
    const HomeTabTextFontPage(),
    const SignInWechatPage(),
  ].obs;

  /// 标签栏列表
  final tabBarList = <BottomNavigationBarItem>[
    const BottomNavigationBarItem(label: '首页', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '名片', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '消息', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '我的', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '图标集', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '字体', icon: Icon(Icons.home)),
    const BottomNavigationBarItem(label: '登录', icon: Icon(Icons.home)),
  ].obs;

  /// 初始化
  Future<void> init() async {
    await Future.wait([
      getAdvertList(),
      getRecommendMerchantList(),
    ]);
  }

  /// 初始化
  @override
  Future<void> onInit() async {
    super.onInit();
    init();
  }

  /// 设置活动下标
  set currentIndex(int newValue) {
    _currentIndex(newValue);
  }

  /// 获取活动下标
  int get currentIndex => _currentIndex.value;

  /// 刷新首页标签页
  Future<void> refreshHomeTabPage() async {}

  /// 获取商品列表
  Future<DSListRequestNetworkResult<HomeProductModel>>
      getProductListByPageIndex(int pageIndex) async {
    final _result = await getProductList(
        request:
            GetProductListRequestEntity(pageIndex: pageIndex, pageLimit: 20));
    final _list = _result.data?.xList ?? [];
    return DSListRequestNetworkResult<HomeProductModel>(
      noMore: _list.isEmpty,
      data: _list,
    );
  }

  /// 获取直播列表
  Future<DSListRequestNetworkResult<GetChatroomListResponseData>>
      getChatroomListByPageIndex(int pageIndex) async {
    final _result = await getChatroomList(
        request: GetChatroomListRequestEntity(skip: pageIndex * 20, limit: 20));
    final _list = _result.data ?? [];
    return DSListRequestNetworkResult<GetChatroomListResponseData>(
      noMore: _list.isEmpty,
      data: _list,
    );
  }
}
