import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart' hide NestedScrollView;
import 'package:get_x_route/get_x_route.dart';

// import 'package:weclubbing/commons/controllers/l10n_controller.dart';
// import 'package:weclubbing/commons/controllers/theme_controller.dart';
// import 'package:weclubbing/commons/get_x/get_x.dart';
// import 'package:weclubbing/commons/l10n/l10n.dart';
// import 'package:weclubbing/commons/models/language_model.dart';
// import 'package:weclubbing/commons/theme/theme.dart';
//
// import 'package:weclubbing/routes/app/controllers/app_controller.dart';
// import 'package:weclubbing/routes/design_widget_example/constants/page_keys.dart';
//
// import 'package:weclubbing/routes/sign/constants/page_keys.dart';
// import 'package:weclubbing/routes/sign/controllers/sign_controller.dart';
//
// import 'package:weclubbing/routes/user/controllers/user_controller.dart';

import 'package:weclubbing/routes/home/bindings/home_binding.dart';
import 'package:weclubbing/routes/home/constants/page_keys.dart';
// import 'package:weclubbing/routes/home/controllers/home_controller.dart';
//
// /// 主页界面
// @GetXRouteGetPage(name: HomePageKeys.home, binding: HomeBinding)
// class HomePage extends GetView<HomeController> {
//   /// 国际化控制器
//   final _l10nController = Get.find<L10nController>();
//
//   /// 主题控制器
//   final _themeController = Get.find<ThemeController>();
//
//   /// app 控制器
//   final _appController = Get.find<AppController>();
//
//   /// 登录控制器
//   final _signController = Get.find<SignController>();
//
//   /// 用户控制器
//   final _userController = Get.find<UserController>();
//
//   /// 国际化 控制器
//   final _l10n = Get.find<L10NTranslations>();
//
//   /// 跳转到组件示例
//   void navigateToDesignWidgetExample() {
//     Get.toNamed<dynamic>(DesignWidgetExamplePageKeys.designWidgetExample);
//   }
//
//   /// 跳转到登录页
//   void navigateToSignIn() {
//     Get.toNamed<dynamic>(SignPageKeys.signIn);
//   }
//
//   /// 改变语言
//   void changeLanguage() {
//     LanguageModel language;
//     if (_l10nController.language.value.locale == 'zh_CN') {
//       language = _l10n.supports[1];
//     } else {
//       language = _l10n.supports[0];
//     }
//     _l10nController.setAppLanguage(language);
//   }
//
//   /// 改变主题
//   void changeTheme() {
//     final mode = _themeController.themeModel.value.mode == CustomThemeMode.light
//         ? CustomThemeMode.dart
//         : CustomThemeMode.light;
//     _themeController.setAppTheme(mode);
//   }
//
//   /// 构建渲染
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('home'.tr),
//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             RaisedButton(
//               onPressed: navigateToDesignWidgetExample,
//               child: const Text('DesignWidgetExample'),
//             ),
//             RaisedButton(
//               onPressed: navigateToSignIn,
//               child: Obx(
//                 () => Text(
//                   _signController.isSignIn &&
//                           _userController.userInfo.value.id != null
//                       ? _userController.userInfo.value.nickname
//                       : 'go_to_sign_in'.tr,
//                 ),
//               ),
//             ),
//             RaisedButton(
//                 onPressed: changeLanguage,
//                 child: Obx(
//                   () => Text(
//                     '${'language'.tr}${'(${_l10nController.language.value.locale})'}',
//                   ),
//                 )),
//             RaisedButton(
//               onPressed: changeTheme,
//               child: Obx(() => Text(
//                     '${'theme'.tr}${'(${_themeController.themeModel.value.mode == CustomThemeMode.light ? 'light' : 'dark'})'}',
//                   )),
//             ),
//             RaisedButton(
//               onPressed: () {},
//               child: Obx(() => Text('ssdid: ${_appController.ssdid.value}')),
//             ),
//             RaisedButton(
//               onPressed: () {},
//               child: Obx(() => Text('salt16: ${_appController.salt16.value}')),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }


/// 主页界面
@GetXRouteGetPage(name: HomePageKeys.home, binding: HomeBinding)
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

///
class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  ///
  TabController tabController;

  ///
  ScrollController scrollController;

  ///
  void _setControllers() {
    tabController = TabController(length: 2, vsync: this);
    scrollController = PrimaryScrollController.of(context);
  }

  ///
  @override
  void initState() {
    _setControllers();
    super.initState();
  }

  ///
  @override
  void didUpdateWidget(HomePage old) {
    super.didUpdateWidget(old);
    _setControllers();
  }

  ///
  @override
  void dispose() {
    tabController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  ///
  @override
  Widget build(BuildContext context) {
    _setControllers();
    scrollController = PrimaryScrollController.of(context);
    print(scrollController);
    print(scrollController?.hasClients);
    return Scaffold(
      body: _buildScaffoldBody(),
      // floatingActionButton: FloatingActionButton(
      //   child: const Icon(Icons.update),
      //   onPressed: () {
      //     //change pinnedHeaderHeight here
      //     final double before = pinnedHeaderHeight;
      //     pinnedHeaderHeight += 100.0;
      //     scrollController.position.applyContentDimensions(
      //         scrollController.position.minScrollExtent,
      //         scrollController.position.maxScrollExtent + before);
      //   },
      // ),
    );
  }

  ///
  double pinnedHeaderHeight;

  ///
  Widget _buildScaffoldBody() {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    pinnedHeaderHeight =
        // statusBar height
        statusBarHeight +
            // pinned SliverAppBar height in header
            kToolbarHeight;
    return NestedScrollView(
      controller: scrollController,
      headerSliverBuilder: (BuildContext c, bool f) {
        return <Widget>[
          SliverAppBar(
            pinned: true,
            expandedHeight: 300.0,
            title: const Text('pinned header height'),
            flexibleSpace: FlexibleSpaceBar(
              // centerTitle: true,
              collapseMode: CollapseMode.pin,
              background: Image.network(
                'https://gimg2.baidu.com/image_search/src=http%3A%2F%2Fa0.att.hudong.com%2F52%2F62%2F31300542679117141195629117826.jpg&refer=http%3A%2F%2Fa0.att.hudong.com&app=2002&size=f9999,10000&q=a80&n=0&g=0n&fmt=jpeg?sec=1616839284&t=5baa3a4336d16cbc4e7e5a301fae23ee',
                fit: BoxFit.cover,
              ),
            ),
          )
        ];
      },
      // 1.[pinned sliver header issue](https://github.com/flutter/flutter/issues/22393)
      pinnedHeaderSliverHeightBuilder: () {
        return pinnedHeaderHeight;
      },
      // 2.[inner scrollables in tabview sync issue](https://github.com/flutter/flutter/issues/21868)
      innerScrollPositionKeyBuilder: () {
        String index = 'Tab';

        index += tabController.index.toString();

        return Key(index);
      },
      body: Column(
        children: <Widget>[
          TabBar(
            controller: tabController,
            labelColor: Colors.blue,
            indicatorColor: Colors.blue,
            indicatorSize: TabBarIndicatorSize.label,
            indicatorWeight: 2.0,
            isScrollable: false,
            unselectedLabelColor: Colors.grey,
            tabs: const <Tab>[
              Tab(text: 'Tab0'),
              Tab(text: 'Tab1'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: tabController,
              children: <Widget>[
                NestedScrollViewInnerScrollPositionKeyWidget(
                  const Key('Tab0'),
                  ListView.builder(
                    // store Page state
                    key: const PageStorageKey<String>('Tab0'),
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (BuildContext c, int i) {
                      return Container(
                        alignment: Alignment.center,
                        height: 60.0,
                        child:
                            Text(const Key('Tab0').toString() + ': ListView$i'),
                      );
                    },
                    itemCount: 50,
                  ),
                ),
                NestedScrollViewInnerScrollPositionKeyWidget(
                  const Key('Tab1'),
                  ListView.builder(
                    // store Page state
                    key: const PageStorageKey<String>('Tab1'),
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (BuildContext c, int i) {
                      return Container(
                        alignment: Alignment.center,
                        height: 60.0,
                        child:
                            Text(const Key('Tab1').toString() + ': ListView$i'),
                      );
                    },
                    itemCount: 50,
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
