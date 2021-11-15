import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/helpers/util.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_vip_counpons_response_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/goods_submit_service.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/product_request.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/payment_password_dailog.dart';
import 'package:weclubbing_design/weclubbing_design.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///提交订单控制器
class GoodsSubmitController extends GetxController with GoodsSubmitService {
  ///构造
  GoodsSubmitController();

  ///
  final goodsController = Get.find<GoodsInfoController>();

  ///用户控制器
  final _userController = Get.find<UserController>();

  ///
  final _payController = Get.put(PayController());

  ///
  final _appController = Get.find<AppController>();

  /// 初始化
  Future<void> init() async {}

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 普通优惠券
  /// chooseSku 选中的sku
  Future<List<GoodsCouponsEntity>> getCoupons(
    Map<String, dynamic> chooseSku,
  ) async {
    List<GoodsCouponsEntity> res = [];

    ///判断是否登录
    if (_userController.userInfo.id != '') {
      final onshelfCode = chooseSku["onshelfCode"] as String;
      final properties = chooseSku["properties"] as String;

      final temp = getGoodsCouponsLists(onshelfCode, properties);

      return temp;
    }
    return res;
  }

  ///获取优惠券,因为会员优惠券是基于普通优惠券基础，所以都一起拿
  ///需要的参数
  ///1、商品code
  ///2、选中的skuProperties
  ///3、provinceCode
  ///4、couponCodes选中会员优惠券id
  ///5、选中购买数量num
  Future<GoodsVipCounponsResponseEntityEntity> getVipCoupons(
    String eventCode,
    String productCode,
    String storeCode,
    Map<String, dynamic> chooseSku,
    String provinceCode,
    List<String> couponCodes,
    List<String> couponIds,
    int num,
  ) async {
    GoodsVipCounponsResponseEntityEntity res =
        GoodsVipCounponsResponseEntityEntity();

    ///判断是否登录
    if (_userController.userInfo.id != '' &&
        eventCode != null &&
        eventCode != "") {
      final onshelfCode = chooseSku["onshelfCode"] as String;
      final properties = chooseSku["properties"] as String;
      final userCode = _userController.userInfo.code as String;

      if (onshelfCode != "" && properties != "") {
        final temp = getGoodsVipCouponList(
            eventCode,
            onshelfCode,
            productCode,
            storeCode,
            userCode,
            num,
            properties,
            couponCodes,
            provinceCode,
            couponIds);

        return temp;
      }
    }
    return res;
  }

  /// 提交订单前校验参数,提交前先校验一轮商品状态
  String submitStatusCheck(GetGoodsInfoResponseData data, Map specMap) {
    String? typeCode = data.product?.typeCode;
    final int stock = specMap["stock"] as int;
    if (data.status == 2 || data.status == 4) {
      return TypeKeys.outOfStock;
    } else if (data.status == 3) {
      return TypeKeys.pastDue;
    } else if (data.status != 1 && data.product?.status != 1) {
      return TypeKeys.invalid;
    } else if (data.merchant?.hidden == 1) {
      return TypeKeys.merchantHidden;
    } else if (typeCode != "virtual" &&
        typeCode != "deposit" &&
        typeCode != "logistics" &&
        typeCode != "service" &&
        typeCode != "estate" &&
        typeCode != "fresh") {
      return TypeKeys.typeInvalid;
    } else if (stock == 0) {
      return TypeKeys.lackStock;
    }

    return TypeKeys.checkOk;
  }

  /// 订单提交校验
  void submitOrderCheck(
      GetGoodsInfoResponseData data,
      Map specMap,
      CustomerAddress address,
      List<GoodsCouponsEntity> coupons,
      GoodsVipCounponsResponseEntityEntity vipCoupons,
      int buyNum,
      String memo,
      String clerkCode) {
    ///判断商品状态
    final String statusString = submitStatusCheck(data, specMap);
    if (statusString == TypeKeys.outOfStock) {
      DSToast.show(text: '该商品已下架，暂不支持购买');
      return;
    } else if (statusString == TypeKeys.pastDue) {
      DSToast.show(text: '该商品已过期，暂不支持购买');
      return;
    } else if (statusString == TypeKeys.invalid) {
      DSToast.show(text: '该商品已失效，暂不支持购买');
      return;
    } else if (statusString == TypeKeys.merchantHidden) {
      DSToast.show(text: '该企业已下架，暂不支持购买');
      return;
    } else if (statusString == TypeKeys.typeInvalid) {
      DSToast.show(text: '该商品只支持预览，暂不支持购买');
      return;
    } else if (statusString == TypeKeys.lackStock) {
      DSToast.show(text: '该商品库存不足，暂不支持购买');
      return;
    }

    /// 定金玩法提示
    if (data.product?.typeCode == "deposit" && data.product?.returnAble == 1) {
      if (specMap["damagePrice"] != null) {
        final int damagePrice = (specMap["damagePrice"] as int) * buyNum;

        ///弹窗提示违约金，然后再调用submit
        DSDialog.show(
            titleText: "支付提醒",
            messageText: "如需退款商家将扣除违约金¥" +
                Util.getPriceInFen2yuan(damagePrice.toString()),
            onConfirm: () {
              ///先测试
              submit(data, specMap, address, coupons, vipCoupons, buyNum, memo,
                  clerkCode);
            });
      }
    }

    ///到店商品核销提示
    else if (data.product?.typeCode == "service" &&
        data.product?.autoFinishTime != null) {
      ///提示核销多少天后核销时间到期，然后再调用submit
      DSDialog.show(
          titleText: "核销期限",
          messageText: "支付成功${data.product?.autoFinishTime}天后，自动核销",
          onConfirm: () {
            ///先测试
            submit(data, specMap, address, coupons, vipCoupons, buyNum, memo,
                clerkCode);
          });
    }

    /// 判断是否要保存物流地址，如果id为空，就是不是现成的地址
    else if (data.product?.typeCode == "logistics" && address.id == null) {
      ///请求提交保存物流地址，然后再调用submit
      DSToast.show(text: '还未处理没有地址情况,生成地址的情况');
      submit(
          data, specMap, address, coupons, vipCoupons, buyNum, memo, clerkCode);
    } else {
      ///先测试
      submit(
          data, specMap, address, coupons, vipCoupons, buyNum, memo, clerkCode);
    }
  }

  ///进一步校验
  void submit(
      GetGoodsInfoResponseData data,
      Map specMap,
      CustomerAddress address,
      List<GoodsCouponsEntity> coupons,
      GoodsVipCounponsResponseEntityEntity vipCoupons,
      int buyNum,
      String memo,
      String clerkCode) {
    final Map<String, dynamic> params = <String, dynamic>{};

    ///地址和定位

    ///实体商品 'logistics', 'service', 'baking'
    if (data.product?.typeCode == 'logistics' ||
        data.product?.typeCode == 'service' ||
        data.product?.typeCode == 'baking') {
      ///到店
      if (data.product?.typeCode == 'service') {
        params['address'] = data.product?.store?.addr;
        params['lng'] = data.product?.store?.lng;
        params['lat'] = data.product?.store?.lat;

        /// 实体去掉了这些字段，加回来再说
        params['provinceName'] = data.provinceName;
        params['provinceCode'] = data.provinceCode;
        params['cityName'] = data.cityName;
        params['cityCode'] = data.cityCode;
        params['areaName'] = data.areaName;
        params['areaCode'] = data.areaCode;
      } else if (data.product?.typeCode == 'logistics') {
        ///真物流
        if (data.addressType == 'user') {
          if (address.linkman.toString().isEmpty) {
            DSToast.show(text: '请填写购买人姓名');
            return;
          }

          if (!checkPhone(address.phone.toString())) {
            DSToast.show(text: '请填写购买人手机号码');
            return;
          }

          if (address.provinceCode.toString().isEmpty ||
              address.cityCode.toString().isEmpty ||
              address.address.toString().isEmpty) {
            DSToast.show(text: '请填写购买人地址');
            return;
          }

          params['address'] = address.provinceName.toString() +
              address.cityName.toString() +
              address.areaName.toString() +
              address.address.toString();
          params['phone'] = address.phone;
          params['linkman'] = address.linkman;
          params['provinceName'] = address.provinceName;
          params['provinceCode'] = address.provinceCode;
          params['cityName'] = address.cityName;
          params['cityCode'] = address.cityCode;
          params['areaName'] = address.areaName;
          params['areaCode'] = address.areaCode;
        } else if (data.addressType == 'merchant') {
          //用商家自己的地址（活动地址）
          params['address'] = data.address;
          params['lng'] = data.lng;
          params['lat'] = data.lat;

          ///实体去掉了，需要放开后放开
          params['phone'] = data.phone;
          params['linkman'] = data.linkman;

          params['provinceName'] = data.provinceName;
          params['provinceCode'] = data.provinceCode;
          params['cityName'] = data.cityName;
          params['cityCode'] = data.cityCode;
          params['areaName'] = data.areaName;
          params['areaCode'] = data.areaCode;
        }
      }
    }

    /// 虚拟商品 'virtual', 'deposit', 'estate'
    else if (data.product?.typeCode == 'virtual' ||
        data.product?.typeCode == 'deposit' ||
        data.product?.typeCode == 'estate') {
      if (address.linkman.toString().isEmpty) {
        DSToast.show(text: '请填写购买人姓名');
        return;
      }
      if (!checkPhone(address.phone.toString())) {
        DSToast.show(text: '请填写购买人手机号码');
        return;
      }
      params['phone'] = address.phone;
      params['linkman'] = address.linkman;
    }

    if (data.productCode.toString().isEmpty) {
      DSToast.show(text: '获取产品信息失败');
    }
    params['productCode'] = data.productCode;
    params['customerOrderMemo'] = memo;

    ///商品价格
    if (specMap["price"].toString().isEmpty ||
        specMap['properties'].toString().isEmpty) {
      DSToast.show(text: '请选择产品规格');
      return;
    }
    params['price'] = specMap["price"];

    if (specMap['stock'] == 0) {
      DSToast.show(text: '购买数量不能少于1');
      return;
    }
    if ((specMap['stock'] as int) < buyNum) {
      DSToast.show(text: '库存数量不足');
      return;
    }
    params['num'] = buyNum;

    ///普通优惠券，把优惠券id都组合起来
    var list = <String>[];
    for (var i = 0; i < coupons.length; i++) {
      list[i] = coupons[i].id as String;
    }

    ///List 序列化
    params['couponIds'] = const JsonEncoder().convert(list);

    /// vip优惠券
    if (vipCoupons.couponCodes != null) {
      params['vipCouponCodes'] =
          const JsonEncoder().convert(vipCoupons.couponCodes);
    }

    params['productName'] = data.title;

    params['eventCode'] = data.code;
    params['onshelfCode'] = data.onshelfCode;
    params['skuProperties'] = specMap['properties'];

    bool useBalance = false;
    if (data.currentUserIsEventStoreVip != null &&
        data.allowCoupon != null &&
        data.currentUserIsEventStoreVip == "1" &&
        data.allowCoupon != "0") {
      useBalance = true;
    }

    if (data.typeCode == 'universalRebate') {
      /// 全民赚佣
      Future.delayed(Duration.zero, () async {
        final oderCode = await rebateEventNewSkuOrder(params);
        checkVipBalance(oderCode, data, vipCoupons, useBalance);
      });
    } else if (data.typeCode == 'original') {
      /// 原价商品
      Future.delayed(Duration.zero, () async {
        final oderCode = await originalEventNewSkuOrder(params);
        checkVipBalance(oderCode, data, vipCoupons, useBalance);
      });
    } else if (data.typeCode == 'inreward') {
      /// 名片商城
      if (clerkCode == "") {
        params['inviteCode'] = _userController.userInfo.code;
      } else {
        params['inviteCode'] = clerkCode;
      }
      Future.delayed(Duration.zero, () async {
        final oderCode = await internalRewardSkuOrderNew(params);
        checkVipBalance(oderCode, data, vipCoupons, useBalance);
      });
    } else {
      DSToast.show(text: '该商品类型不支持购买');
      return;
    }
  }

  ///校验是否可以会员充值卷抵扣
  void checkVipBalance(String orderCode, GetGoodsInfoResponseData data,
      GoodsVipCounponsResponseEntityEntity vipCoupons, bool useBalance) {
    if (orderCode != "") {
      int balance = 0;
      if (vipCoupons.allowDeductionBalance != 0 &&
          data.isVipStore == "1" &&
          data.currentUserIsEventStoreVip == "1" &&
          data.allowCoupon != "0") {
        balance = vipCoupons.allowDeductionBalance ?? 0;
      }

      if (useBalance && balance > 0) {
        /// 使用支付密码校验

        PaymentPassword.show(
            message: "请输入支付密码",
            result: (value, pin) {
              final String password = pin;
              if (value && password != "") {
                final rsaPK = _appController.computedRSAPublicKey;
                _payController.paySubmit(
                    model: ProductRequest(
                      orderCode: orderCode,
                      deductBalance: 1,
                      password: rsaPK!.encrypt(password),
                      // orderCode: "",
                    ),
                    type: BuyType.product,
                    callBack: (value) {
                      value
                          ? Get.toNamed<dynamic>(GoodsPageKeys.paySuccess)
                          : null;
                    });
              } else {
                DSToast.show(text: '密码错误');
              }
            });
      } else {
        /// 直接调起支付
        ///
        _payController.paySubmit(
            model: ProductRequest(
              orderCode: orderCode,
              deductBalance: 0,
              // orderCode: "",
            ),
            type: BuyType.product,
            callBack: (value) {
              Get.toNamed<dynamic>(GoodsPageKeys.paySuccess);
            });
      }
    }
  }

  /// 填写手机是否正确
  bool checkPhone(String input) {
    if (input.isEmpty) {
      DSToast.show(text: '手机号码为空');
      return false;
    } else if (input.length != 11) {
      DSToast.show(text: '手机号码错误');
      return false;
    } else if (!RegExp(r"1[0-9]\d{9}$").hasMatch(input)) {
      DSToast.show(text: '手机号码错误');
      return false;
    }
    return true;
  }
}
