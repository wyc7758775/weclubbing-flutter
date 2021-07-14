import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/sign/controllers/sign_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:flutter/material.dart';

import 'package:get_x_route_annotation/get_x_route_annotation.dart';

import 'package:weclubbing_design/weclubbing_design.dart';

import 'package:com_weclubbing_vicpalm/widgets/iconfont/iconfont.dart';

import '../constants/page_keys.dart';

///
@GetXRouteGetPage(name: HomePageKeys.homeIconfont)
class HomeTabIconfontPage extends StatelessWidget {
  /// 登录控制器
  final _signController = Get.find<SignController>();

  /// 用户控制器
  final _userController = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    const size = 120.0;
    const iconSize = 60.0;
    final crossAxisCount = (MediaQuery.of(context).size.width ~/ size).floor();
    final children = <Widget>[];
    final icons = _iconfontIcons.keys.toList();
    for (var i = 0; i < icons.length; i++) {
      final _iconKey = icons[i];
      final _icon = _iconfontIcons[_iconKey];
      children.add(
        Container(
          width: size,
          height: size,
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: iconSize,
                height: iconSize,
                child: DSIcon(
                  icon: _icon,
                  color: Colors.blue,
                  size: 40,
                  dot: (i + 1) % 3 == 0,
                  badge: (i + 1) % 5 == 0 ? (i + 1).toString() : null,
                  onPress: (i + 1) % 2 == 0 ? () {} : null,
                  onLongPress: (i + 1) % 2 == 0 ? () {} : null,
                ),
              ),
              DSText(data: _iconKey),
            ],
          ),
        ),
      );
    }
    return Scaffold(
      appBar: DSNavBar(
        titleText: '图标集',
        showLeading: false,
        actions: [
          Obx(
            () => Container(
              padding: const EdgeInsets.only(right: 16),
              child: DSButton(
                text: _signController.isSignIn
                    ? _userController.userInfo.nickname
                    : '登录',
                type: DSButtonType.primary,
                onPress: toggleSign,
              ),
            ),
          ),
        ],
      ),
      body: GridView.count(
        crossAxisCount: crossAxisCount,
        children: children,
      ),
    );
  }

  /// 登录
  void toggleSign() {
    if (_signController.isSignIn) {
      _signController.signOut();
    } else {
      _signController.signInWithUsernameAndPassword(
        '18933333333',
        '123456',
      );
    }
  }
}

/// 所有图标
final _iconfontIcons = <String, IconData>{
  'iconspread': Iconfont.iconspread,
  'iconPhysicalgoods20px': Iconfont.iconPhysicalgoods20px,
  'icon3D': Iconfont.icon3D,
  'iconupdate': Iconfont.iconupdate,
  'iconpicture': Iconfont.iconpicture,
  'iconvirtualgoods20px': Iconfont.iconvirtualgoods20px,
  'iconposition': Iconfont.iconposition,
  'liuliang': Iconfont.liuliang,
  'icondaifukuan': Iconfont.icondaifukuan,
  'icondaifahuo': Iconfont.icondaifahuo,
  'icondaihexiao': Iconfont.icondaihexiao,
  'icondaishouhuo': Iconfont.icondaishouhuo,
  'iconmenugoodsgray22px': Iconfont.iconmenugoodsgray22px,
  'iconmaterialwarehouse': Iconfont.iconmaterialwarehouse,
  'iconhot': Iconfont.iconhot,
  'iconziyuanguangchang': Iconfont.iconziyuanguangchang,
  'iconlearninggarden': Iconfont.iconlearninggarden,
  'iconenterpriserecruitment': Iconfont.iconenterpriserecruitment,
  'iconaftersales': Iconfont.iconaftersales,
  'iconposition12': Iconfont.iconposition12,
  'yinhang': Iconfont.yinhang,
  'pufayinhang': Iconfont.pufayinhang,
  'xingyeyinhang': Iconfont.xingyeyinhang,
  'minshengyinhang': Iconfont.minshengyinhang,
  'iconbankcard': Iconfont.iconbankcard,
  'iconbusiness': Iconfont.iconbusiness,
  'icondingdan': Iconfont.icondingdan,
  'iconfabu': Iconfont.iconfabu,
  'iconfiles': Iconfont.iconfiles,
  'iconbusinessteam': Iconfont.iconbusinessteam,
  'iconcompany': Iconfont.iconcompany,
  'iconenterpriseinformation': Iconfont.iconenterpriseinformation,
  'icontuiguangguanli': Iconfont.icontuiguangguanli,
  'iconvideo1': Iconfont.iconvideo1,
  'iconvideotuiguangshouyi': Iconfont.iconvideotuiguangshouyi,
  'jiansheyinhang': Iconfont.jiansheyinhang,
  'iconfreighttemplate': Iconfont.iconfreighttemplate,
  'jiaotongyinhang': Iconfont.jiaotongyinhang,
  'huaxiayinhang': Iconfont.huaxiayinhang,
  'iconQR': Iconfont.iconQR,
  'hongbao': Iconfont.hongbao,
  'nongyeyinhang': Iconfont.nongyeyinhang,
  'qiyeguanli': Iconfont.qiyeguanli,
  'zhongguoyinhang': Iconfont.zhongguoyinhang,
  'zhaoshangyinhang': Iconfont.zhaoshangyinhang,
  'zhongxinyinhang': Iconfont.zhongxinyinhang,
  'qianbaotixian': Iconfont.qianbaotixian,
  'iconsetting': Iconfont.iconsetting,
  'iconlianxi': Iconfont.iconlianxi,
  'iconEnter20px': Iconfont.iconEnter20px,
  'iconzhengzhi': Iconfont.iconzhengzhi,
  'iconsaoyisao': Iconfont.iconsaoyisao,
  'app': Iconfont.app,
  'iconhistory': Iconfont.iconhistory,
  'tixianjilu': Iconfont.tixianjilu,
  'tuiguangzhuanqian': Iconfont.tuiguangzhuanqian,
  'iconqiyebiaogan': Iconfont.iconqiyebiaogan,
  'iconmessege': Iconfont.iconmessege,
  'iconwork': Iconfont.iconwork,
  'icongou': Iconfont.icongou,
  'icon1': Iconfont.icon1,
  'xiaoshouzonge': Iconfont.xiaoshouzonge,
  'fenxiangmingpian': Iconfont.fenxiangmingpian,
  'trianglepulldown': Iconfont.trianglepulldown,
  'iconadd': Iconfont.iconadd,
  'shezhi': Iconfont.shezhi,
  'iconcall': Iconfont.iconcall,
  'qixiajingying': Iconfont.qixiajingying,
  'lianxidianhua': Iconfont.lianxidianhua,
  'shouzhi': Iconfont.shouzhi,
  'iconshangjiazhuye': Iconfont.iconshangjiazhuye,
  'appiconbusinesscardsharing': Iconfont.appiconbusinesscardsharing,
  'iconxuexiyuandi': Iconfont.iconxuexiyuandi,
  'iconxiaochengxu': Iconfont.iconxiaochengxu,
  'iconshoppingcartback': Iconfont.iconshoppingcartback,
  'iconcompany1': Iconfont.iconcompany1,
  'iconcircleadd': Iconfont.iconcircleadd,
  'icon': Iconfont.icon,
  'xiaoshouzongliang': Iconfont.xiaoshouzongliang,
  'home': Iconfont.home,
  'mine': Iconfont.mine,
  'iconenterprisesearch': Iconfont.iconenterprisesearch,
  'mingpianjiaohuan': Iconfont.mingpianjiaohuan,
  'icontuiguangguanli2': Iconfont.icontuiguangguanli2,
  'iconqiyepaiming': Iconfont.iconqiyepaiming,
  'iconsearch': Iconfont.iconsearch,
  'iconmanagerfull': Iconfont.iconmanagerfull,
  'shenfen': Iconfont.shenfen,
  'iconzan': Iconfont.iconzan,
  'iconshareback': Iconfont.iconshareback,
  'iconcollect': Iconfont.iconcollect,
  'iconhuoyuan': Iconfont.iconhuoyuan,
  'iconmore': Iconfont.iconmore,
  'qiyequnliao': Iconfont.qiyequnliao,
  'iconsousuo': Iconfont.iconsousuo,
  'iDcard': Iconfont.iDcard,
  'icongengduo': Iconfont.icongengduo,
  'iconcirclequestion': Iconfont.iconcirclequestion,
  'iconsearch3': Iconfont.iconsearch3,
};
