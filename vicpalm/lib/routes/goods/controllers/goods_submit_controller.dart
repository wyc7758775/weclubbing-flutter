import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/type_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/goods_info_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/get_goods_info_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_vip_counpons_response_entity_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/services/goods_submit_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/controllers/user_controller.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

///提交订单控制器
class GoodsSubmitController extends GetxController with GoodsSubmitService {
  ///构造
  GoodsSubmitController();

  ///
  final goodsController = Get.find<GoodsInfoController>();

  ///用户控制器
  final _userController = Get.find<UserController>();

  /// 初始化
  Future<void> init() async {}

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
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
      final damagePrice =
          ((specMap["damagePrice"] as int) / 100).toDouble() * buyNum;

      ///弹窗提示违约金，然后再调用submit
    }

    ///到店商品核销提示
    if (data.product?.typeCode == "service" &&
        data.product?.autoFinishTime != null) {
      ///提示核销多少天后核销时间到期，然后再调用submit
    }

    /// 判断是否要保存物流地址，如果id为空，就是不是现成的地址
    if (data.product?.typeCode == "logistics" && address.id == null) {
      ///请求提交保存物流地址，然后再调用submit
    }

    ///先测试
    submit(
        data, specMap, address, coupons, vipCoupons, buyNum, memo, clerkCode);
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

    if (data.typeCode == 'universalRebate') {
      /// 全民赚佣
      rebateEventNewSkuOrder(params);
    } else if (data.typeCode == 'original') {
      /// 原价商品
      originalEventNewSkuOrder(params);
    } else if (data.typeCode == 'inreward') {
      /// 名片商城
      params['inviteCode'] = clerkCode;
      internalRewardSkuOrderNew(params);
    } else {
      DSToast.show(text: '该商品类型不支持购买');
      return;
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
