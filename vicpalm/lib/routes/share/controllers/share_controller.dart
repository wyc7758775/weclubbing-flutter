import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/constants/app_config.dart';
import 'package:com_weclubbing_vicpalm/constants/urls.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/daily_poster/wechat_appId_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/constants/share_path.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_callback_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_card_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_dynamic_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_estate_layout_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_invite_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_learn_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_live_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_merchant_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_pre_show_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_product_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_settle_365_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/model/share_settle_exclusive_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/share/services/share_service.dart';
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

  ///邀请365入驻
  settle365,

  ///邀请专属名片
  settleExclusive,
}

///分享途径
enum SharePath {
  ///小程序
  mini,

  ///h5
  h5,

  ///海报
  poster,
}

///分享控制器
class ShareController extends GetxController with ShareService {
  ///
  ShareController();
  final _userController = Get.find<UserController>();

  ///
  final _wechatParams = WechatAppIdEntity().obs;

  ///
  WechatAppIdEntity get wechatParams => _wechatParams.value;

  ///  初始化
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  ///分享，不用直接调用方法了，直接调用这个，只是传入模型的时候需要传正确
  void getShareParams(
      {required ShareType type,
      required SharePath path,
      required dynamic model,
      required Function(ShareCallbackEntity result)? callBack}) {
    if (type == ShareType.merchant || type == ShareType.estateMerchant) {
      final obj = model as ShareMerchantEntity;
      getShareMerchant(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.clerk ||
        type == ShareType.temporaryClerk ||
        type == ShareType.clerkShop) {
      final obj = model as ShareCardEntity;
      getShareCard(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.dynamic) {
      final obj = model as ShareDynamicEntity;
      getShareDynamic(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.product) {
      final obj = model as ShareProductEntity;
      getShareProduct(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.product || type == ShareType.estateProduct) {
      final obj = model as ShareProductEntity;
      getShareProduct(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.pushLive || type == ShareType.pullLive) {
      final obj = model as ShareLiveEntity;
      getShareLive(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.invite) {
      final obj = model as ShareInviteEntity;
      getShareInvite(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.estateLayout) {
      final obj = model as ShareEstateLayoutEntity;
      getShareEstateLayout(
          type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.learn) {
      final obj = model as ShareLearnEntity;
      getShareLearn(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.preShow) {
      final obj = model as SharePreShowEntity;
      getSharePreShow(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.settle365) {
      final obj = model as ShareSettle365Entity;
      getShareSettle365(type: type, path: path, model: obj, callBack: callBack);
    } else if (type == ShareType.settleExclusive) {
      final obj = model as ShareSettleExclusiveEntity;
      getShareSettleExclusive(
          type: type, path: path, model: obj, callBack: callBack);
    }
  }

  ///分享主页
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareMerchant(
      {required ShareType type,
      required SharePath path,
      required ShareMerchantEntity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    if (type == ShareType.merchant) {}
    final userId = model.userId ?? "";
    final merchantCode = model.merchantCode ?? "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = await getWxMinId(type: type, merchantCode: merchantCode);

    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;
    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: merchantCode,
          model: model.toMap()));
    }
  }

  /// 分享商品
  ///
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareProduct(
      {required ShareType type,
      required SharePath path,
      required ShareProductEntity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    final userId = model.userId ?? "";
    final merchantCode = model.merchantCode ?? "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = await getWxMinId(type: type, merchantCode: merchantCode);

    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;

    final params = await packParams(
      type: type,
      path: path,
      userId: userId,
      wxMinId: wxMinId,
      merchantCode: merchantCode,
      model: model.toMap(),
    );

    if (callBack != null) {
      callBack(params);
    }
  }

  /// 分享名片
  ///
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareCard({
    required ShareType type,
    required SharePath path,
    required ShareCardEntity model,
    required Function(ShareCallbackEntity result)? callBack,
  }) async {
    final userId = model.userId ?? "";
    final merchantCode = model.merchantCode ?? "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(
      type: type,
      path: SharePath.mini,
    );
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = await getWxMinId(type: type, merchantCode: merchantCode);

    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;

    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: merchantCode,
          model: model.toMap()));
    }
  }

  ///分享直播间
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareLive(
      {required ShareType type,
      required SharePath path,
      required ShareLiveEntity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    final userId = model.userId ?? "";
    final merchantCode = model.merchantCode ?? "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = await getWxMinId(type: type, merchantCode: merchantCode);

    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;
    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: merchantCode,
          model: model.toMap()));
    }
  }

  ///分享动态
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareDynamic(
      {required ShareType type,
      required SharePath path,
      required ShareDynamicEntity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    final userId = model.userId ?? "";
    final merchantCode = model.merchantCode ?? "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = await getWxMinId(type: type, merchantCode: merchantCode);

    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;
    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: merchantCode,
          model: model.toMap()));
    }
  }

  ///分享邀请
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareInvite(
      {required ShareType type,
      required SharePath path,
      required ShareInviteEntity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    final userId = model.userId ?? "";
    final merchantCode = model.merchantCode ?? "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = await getWxMinId(type: type, merchantCode: merchantCode);

    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;
    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: merchantCode,
          model: model.toMap()));
    }
  }

  ///分享学习园地
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareLearn(
      {required ShareType type,
      required SharePath path,
      required ShareLearnEntity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    final userId = model.userId ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = AppConfig.wxMinId;

    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;
    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: "",
          model: model.toMap()));
    }
  }

  ///分享预播
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getSharePreShow(
      {required ShareType type,
      required SharePath path,
      required SharePreShowEntity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    final userId = model.userId ?? "";
    final merchantCode = model.merchantCode ?? "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = await getWxMinId(type: type, merchantCode: merchantCode);

    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;
    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: merchantCode,
          model: model.toMap()));
    }
  }

  ///分享房地产
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareEstateLayout(
      {required ShareType type,
      required SharePath path,
      required ShareEstateLayoutEntity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    final userId = model.userId ?? "";
    final merchantCode = model.merchantCode ?? "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = await getWxMinId(type: type, merchantCode: merchantCode);
    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;

    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: merchantCode,
          model: model.toMap()));
    }
  }

  ///分享邀请365
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareSettle365(
      {required ShareType type,
      required SharePath path,
      required ShareSettle365Entity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    final userId = model.userId ?? "";
    String merchantCode = "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    final wxMinId = await getWxMinId(type: type, merchantCode: merchantCode);
    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;

    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: merchantCode,
          model: model.toMap()));
    }
  }

  ///分享邀请专属名片
  /// * [type] 分享类型
  /// * [path] 分享途径，min,h5
  /// * [model] 对应的数据model
  /// * [callBack] 回调函数
  void getShareSettleExclusive(
      {required ShareType type,
      required SharePath path,
      required ShareSettleExclusiveEntity model,
      required Function(ShareCallbackEntity result)? callBack}) async {
    final userId = model.userId ?? "";
    String merchantCode = "";
    final clerkCode = model.clerkCode ?? "";
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);
    final userInfo = _userController.userInfo;

    ///判断是否必须userCode，不必要就拿了
    if (SharePathKeys.requireUserCode[miniShareKey] == true) {
      ///如果没传，且必要传的时候，没有就用用户的code
      if (clerkCode == "") {
        if (userId != "") {
          final code = await getUserCode(userId: userId);
          model.clerkCode = code;
          model.clerk_code = code;
        } else {
          model.clerkCode = userInfo.code;
          model.clerk_code = userInfo.code;
        }
      } else {
        //防止只传了一个
        model.clerk_code = model.clerkCode;
      }
    }
    model.batchShare = Util.getBatchShare(userId: userId);

    ///获取wxMinId
    String wxMinId = "gh_73fed31639fe";
    model.key = SharePathKeys.miniPageKeys[miniShareKey];
    model.wxMinId = wxMinId;
    model.wxRouter = SharePathKeys.miniPath[miniShareKey]; //后续得改成网络获取的路径
    model.higherLevelCode = userInfo.code;

    if (callBack != null) {
      callBack(await packParams(
          type: type,
          path: path,
          userId: userId,
          wxMinId: wxMinId,
          merchantCode: merchantCode,
          model: model.toMap()));
    }
  }

  ///merchant组合参数,返回batchId
  Future<ShareCallbackEntity> packParams({
    required ShareType type,
    required SharePath path,
    required String wxMinId,
    required String userId,
    required String merchantCode,
    required Map<String, dynamic> model,
  }) async {
    final rModel = ShareCallbackEntity();
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);

    final param = model;
    final batchId = await getBatchId(param);

    if (batchId != "") {
      rModel.batchId = batchId;
      rModel.userName = wxMinId;
      final pathMini = SharePathKeys.miniPath[miniShareKey] ?? "";
      final pathH5 = getH5Path(type: type);
      if (pathMini != "") {
        rModel.webPageUrl = pathMini + "?batchId=" + batchId;
      }
      if (pathH5 != "") {
        rModel.link = pathH5 + "?batchId=" + batchId;
      }
    }

    ///如果是海报的话
    if (path == SharePath.poster) {
      String wxId = type != ShareType.settleExclusive
          ? AppConfig.miniAppId
          : "wx9a08252aae00842f";
      String miniPath = SharePathKeys.miniPath[miniShareKey] ?? "";
      if (wechatParams.appId != null &&
          wechatParams.appId != "" &&
          wechatParams.sameSubject != null &&
          wechatParams.json != null) {
        String appId = wechatParams.appId ?? "";
        final sameProject = wechatParams.sameSubject;
        dynamic json = jsonDecode(wechatParams.json ?? "");
        final posterType = SharePathKeys.miniConfigKey[miniShareKey];
        if (sameProject == 1 &&
            json[posterType] != null &&
            json[posterType] != "") {
          wxId = appId;
          miniPath = json[posterType] as String;
        }
      }
      if (batchId != "") {
        final qrCode = await getWxmlQrcodeMap(
            userId: userId,
            scene: "batchId=" + batchId,
            appId: wxId,
            size: "500",
            page: miniPath,
            merchantCode: merchantCode,
            loading: true);
        rModel.miniQrcode = qrCode;
      }
    }

    ///三码合一
    String qrCodeConfig = SharePathKeys.qrCodeConfig[miniShareKey] ?? "";
    if (qrCodeConfig != "") {
      rModel.qrCode = qrCodeConfig + "?batchId=" + batchId;
    }

    return rModel;
  }

  ///获取微信是否分享到独立小程序
  Future<String> getWxMinId(
      {required ShareType type, required String merchantCode}) async {
    String wxMinId = AppConfig.wxMinId;
    final miniShareKey = getShareKey(type: type, path: SharePath.mini);

    ///batch
    ///获取到微信信息
    final result = await getWechatAppId(
        key: "merchantCode", value: merchantCode, type: "wxml");
    _wechatParams(result);
    int sameSubject = 0; //是否同一个主体
    bool sameSubjectPathsReal = false; //是否配置有路径
    if (result != null &&
        result.mpId != null &&
        result.mpId != "" &&
        result.json != null) {
      sameSubject = result.sameSubject ?? 0;

      final projects = result.json ?? "";

      ///dynamic mapSameObject = jsonDecode(projects);

      final typeKey = SharePathKeys.miniConfigKey[miniShareKey] ?? "";
      if (typeKey != "" && projects.indexOf(typeKey) > 0) {
        sameSubjectPathsReal = true;
      }

      if (sameSubject == 1 && sameSubjectPathsReal) {
        wxMinId = result.mpId ?? "";
      }
    }
    return wxMinId;
  }

  ///获取用户code
  Future<String> getUserCode({required String userId}) async {
    String userCode = _userController.userInfo.code ?? "";
    String minUserId = _userController.userInfo.id ?? "";

    //不是自己本人情况下获取新的
    if (userId != "" && minUserId != userId) {
      final info = await _userController.getUserInfoByIdService(userId: userId);
      if (info != null && info.data != null) {
        userCode = info.data!.code ?? "";
      }
    }
    return userCode;
  }

  ///获取H5路径
  String getH5Path({required ShareType type}) {
    String? key = "";

    ///判断是测试服还是正式服
    final devOrPro = Urls.mediaPrefix.indexOf("test") > 0 ? 'dev' : 'pro';

    switch (type) {
      case ShareType.merchant:
        key = SharePathKeys.h5ShopMerchant[devOrPro] ?? "";
        break;
      case ShareType.estateMerchant:
        key = SharePathKeys.h5EstateMerchant[devOrPro] ?? "";
        break;
      case ShareType.clerk:
        key = SharePathKeys.h5Clerk[devOrPro] ?? "";
        break;
      case ShareType.temporaryClerk:
        key = SharePathKeys.h5Clerk[devOrPro] ?? "";
        break;
      case ShareType.dynamic:
        key = SharePathKeys.h5Dynamic[devOrPro] ?? "";
        break;
      case ShareType.clerkShop:
        key = "";
        break;
      case ShareType.product:
        key = SharePathKeys.h5shopProduct[devOrPro] ?? "";
        break;
      case ShareType.estateProduct:
        key = SharePathKeys.h5estateProduct[devOrPro] ?? "";
        break;
      case ShareType.estateLayout:
        key = SharePathKeys.h5estateLayout[devOrPro] ?? "";
        break;
      case ShareType.pushLive:
        key = SharePathKeys.h5PushLive[devOrPro] ?? "";
        break;
      case ShareType.pullLive:
        key = SharePathKeys.h5PullLive[devOrPro] ?? "";
        break;
      case ShareType.invite:
        key = "";
        break;
      case ShareType.learn:
        key = SharePathKeys.h5Learn[devOrPro] ?? "";
        break;
      case ShareType.preShow:
        key = SharePathKeys.h5PreShow[devOrPro] ?? "";
        break;
      case ShareType.settle365:
        key = "";
        break;
      case ShareType.settleExclusive:
        key = "";
        break;
      default:
        break;
    }

    return key;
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
      case ShareType.settle365:
        key = path == SharePath.mini ? "settleIn365" : "";
        break;
      case ShareType.settleExclusive:
        key = path == SharePath.mini ? "settleInExclusive" : "";
        break;
      default:
        break;
    }
    return key;
  }
}
