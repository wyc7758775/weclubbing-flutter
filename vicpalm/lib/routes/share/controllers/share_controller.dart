import 'dart:convert';

import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/share_path.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_merchant_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/services/share_service.dart';
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';

///分享 类型
enum ShareType {
  ///普通主页
  merchant,

  ///房地产主页
  estateMerchant,

  ///小程序名片
  clerk,

  ///临时名片
  temporaryClerk,

  ///小程序动态
  dynamic,

  ///小程序名片商城
  clerkShop,

  ///商品
  product,

  ///房地产商品
  estateProduct,

  ///房地产户型图
  estateLayout,

  ///推流直播
  pushLive,

  ///观看直播
  pullLive,

  ///邀请合伙人
  invite,

  ///学习园地
  learn,

  ///预播分享
  preShow,
}

///分享途径
enum SharePath {
  ///小程序
  mini,

  ///h5
  h5,
}

///分享控制器
class ShareController extends GetxController with ShareService {
  ///
  ShareController();
  final _userController = Get.find<UserController>();

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  /// 提交支付, 传类型和参数
  ///
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getSharePathWithType(
      {required ShareType type,
      required SharePath path,
      required dynamic model,
      Function(bool result)? callBack}) {
    Map<String, dynamic> param;
    switch (type) {
      case ShareType.merchant:
        break;
    }
  }

  ///merchant组合参数,返回batchId
  Future<String> packMerchant({
    required ShareType type,
    required SharePath path,
    required dynamic model,
  }) async {
    final params = model as ShareMerchantEntity;
    final userId = params.userId ?? "";
    final merchantCode = params.merchantCode ?? "";
    final userInfo = _userController.userInfo;
    final clerkCode = params.clerkCode ?? "";
    params.batchShare = Util.getBatchShare(userId: userId);

    ///没有就用用户的code
    if (clerkCode == "") {
      params.clerkCode = userInfo.code;
      params.clerk_code = userInfo.code;
    } else {
      params.clerk_code = params.clerkCode;
    }

    ///获取到微信信息
    final result = await getWechatAppId(
        key: "merchantCode", value: merchantCode, type: "wxml");
    String wxMinId = AppConfig.wxMinId;
    int sameSubject = 0; //是否同一个主体
    bool sameSubjectPathsReal = false; //是否配置有路径
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final h5ShareKey = getShareKey(type: type, path: SharePath.h5);
    if (result != null &&
        result.mpId != null &&
        result.mpId != "" &&
        result.json != null) {
      sameSubject = result.sameSubject ?? 0;
      wxMinId = result.mpId ?? "";
      final projects = result.json ?? "";

      final typeKey = SharePathKeys.miniConfigKey[miniShareKey] ?? "";
      if (typeKey != "" && projects.indexOf(typeKey) > 0) {
        sameSubjectPathsReal = true;
      }
    }

    switch (path) {
      case SharePath.mini:
        params.path = SharePathKeys.miniPath[miniShareKey];
        params.key = SharePathKeys.miniPageKeys[miniShareKey];
        break;
      case SharePath.h5:
        params.wxMinId = SharePathKeys.miniPath[h5ShareKey];
        params.wxMinId = SharePathKeys.miniPageKeys[h5ShareKey];
        break;
      default:
        break;
    }
    return "";
  }

  ///分享key
  String getShareKey({required ShareType type, required SharePath path}) {
    String key = "";
    switch (type) {
      case ShareType.merchant:
        key = path == SharePath.mini ? "shopMerchant" : "h5ShopMerchant";
        break;
      case ShareType.estateMerchant:
        key = path == SharePath.mini ? "estateMerchant" : "h5EstateMerchant";
        break;
      case ShareType.clerk:
        key = path == SharePath.mini ? "clerk" : "h5Clerk";
        break;
      case ShareType.temporaryClerk:
        key = path == SharePath.mini ? "temporaryClerk" : "h5Clerk";
        break;
      case ShareType.dynamic:
        key = path == SharePath.mini ? "dynamic" : "h5Dynamic";
        break;
      case ShareType.clerkShop:
        key = path == SharePath.mini ? "clerkShop" : "";
        break;
      case ShareType.product:
        key = path == SharePath.mini ? "shopProduct" : "h5shopProduct";
        break;
      case ShareType.estateProduct:
        key = path == SharePath.mini ? "estateProduct" : "h5estateProduct";
        break;
      case ShareType.estateLayout:
        key = path == SharePath.mini ? "estateLayout" : "h5estateLayout";
        break;
      case ShareType.pushLive:
        key = path == SharePath.mini ? "pushLive" : "h5PushLive";
        break;
      case ShareType.pullLive:
        key = path == SharePath.mini ? "pullLive" : "h5PullLive";
        break;
      case ShareType.invite:
        key = path == SharePath.mini ? "invite" : "";
        break;
      case ShareType.learn:
        key = path == SharePath.mini ? "learning" : "h5Learn";
        break;
      case ShareType.preShow:
        key = path == SharePath.mini ? "preShow" : "h5PreShow";
        break;
      default:
        break;
    }
    return key;
  }
}
