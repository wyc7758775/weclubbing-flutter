import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/cart_logistics_temple_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/shopping_cart_submit_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/shopping_request.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class OrderMakeController extends GetxController with OrderMakeService {
  /// 初始化
  OrderMakeController();

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    init();
  }

  /// 初始化控制器
  Future<void> init() async {}

  final _payController = Get.put(PayController());

  ///
  final _addressController = Get.find<AddressController>();

  /// 是否使用会员卡充值抵扣
  final _useDiscount = false.obs;

  /// 是否使用会员卡充值抵扣
  bool get useDiscount => _useDiscount.value;

  /// 是否使用会员卡充值抵扣
  set useDiscount(bool value) {
    _useDiscount(value);
  }

  ///购物车信息
  final _chooseList = <ShoppingCartEntity>[].obs;

  ///物流模板信息
  final logisticsTemple = <CartLogisticsTempleEntity>[].obs;

  ///取值
  List<ShoppingCartEntity> get chooseList => _chooseList;

  ///vip 优惠券
  final vipCouponList = <ShoppingCartSubmitResponseEntity>[].obs;

  ///把vip 优惠券传以企业code为key的map
  final vipCouponMap = <String, ShoppingCartSubmitResponseEntity>{}.obs;

  ///赋值
  set chooseList(List<ShoppingCartEntity> shoppingCartResponse) {
    for (final ShoppingCartEntity entity in shoppingCartResponse) {
      for (final ShoppingCartItems item in entity.items) {
        if (item.productTypeCode == "logistics") {
          entity.logisticsItems.add(item);
        } else if (item.productTypeCode == "service") {
          entity.serviceItems.add(item);
        } else if (item.productTypeCode == "virtual") {
          entity.virtualItems.add(item);
        } else if (item.productTypeCode == "deposit") {
          entity.depositItems.add(item);
        } else if (item.productTypeCode == "fresh") {
          entity.freshItems.add(item);
        }
      }
    }

    _chooseList(shoppingCartResponse);
  }

  ///购物车参数提交
  void submitCart() {
    ///购物车参数
    final List<dynamic> carts = <dynamic>[];

    /// 会员优惠券vipCouponCodesPram
    final List<dynamic> vipCouponCodesPram = <dynamic>[];

    ///是否使用充值券
    final deductBalance = useDiscount ? 1 : 0;

    final address = _addressController.customerChooseAddress;

    /// 物流商品

    for (final ShoppingCartEntity entity in _chooseList) {
      for (final ShoppingCartItems item in entity.items) {
        Map<String, dynamic> param = <String, dynamic>{};

        /// 商家code
        param["id"] = item.id;
        param["num"] = item.num;
        param["storeCode"] = entity.storeCode;

        ///普通优惠券
        List<dynamic> coupons = item.coupons ?? <dynamic>[];
        List<dynamic> couponsArray = <dynamic>[];
        for (final coupon in coupons) {
          couponsArray.add(coupon.id);
        }
        param["couponIds"] = couponsArray;

        ///vip优惠券
        ///如果使用优惠券
        final scode = entity.storeCode ?? "";
        if (scode != "") {
          final Map<String, dynamic> vipCouponCodes = <String, dynamic>{};
          vipCouponCodes["storeCode"] = scode;
          vipCouponCodes["vipCouponCodes"] =
              vipCouponMap[scode]?.currentUseVipCouponCodes ?? [];

          vipCouponCodesPram.add(vipCouponCodes);
        }
        if (useDiscount) {}

        ///筛选出物流
        if (item.productTypeCode == "logistics") {
          /// 这里还要排查物流模板是否支持物流
          if (address.phone.toString().isEmpty ||
              address.linkman.toString().isEmpty ||
              address.provinceCode.toString().isEmpty ||
              address.cityCode.toString().isEmpty ||
              address.address.toString().isEmpty) {
            DSToast.show(text: '请选物流地址');
            return;
          }
          param["address"] = address.address;
          param["phone"] = address.phone;
          param["linkman"] = address.linkman;
          param["provinceName"] = address.provinceName;
          param["provinceCode"] = address.provinceCode;
          param["cityName"] = address.cityName;
          param["cityCode"] = address.cityCode;
          param["areaName"] = address.areaName;
          param["areaCode"] = address.areaCode;
        } else if (item.productTypeCode == "service") {
          //到店商品
          param["address"] = item.event?.address;
          param["phone"] = item.event?.phone;
          param["linkman"] = item.event?.linkman;
          param["provinceName"] = item.event?.provinceName;
          param["provinceCode"] = item.event?.provinceCode;
          param["cityName"] = item.event?.cityName;
          param["cityCode"] = item.event?.cityCode;
          param["areaName"] = item.event?.areaName;
          param["areaCode"] = item.event?.areaCode;
          param["areaCode"] = item.event?.areaCode;
        } else if (item.productTypeCode == "virtual") {
          //虚拟商品
          if (address.phone.toString().isEmpty ||
              address.linkman.toString().isEmpty ||
              address.address.toString().isEmpty) {
            DSToast.show(text: '请选物流地址');
            return;
          }
          param["address"] = address.address;
          param["phone"] = address.phone;
          param["linkman"] = address.linkman;
        } else if (item.productTypeCode == "deposit") {
          //定金商品
          if (address.phone.toString().isEmpty ||
              address.linkman.toString().isEmpty ||
              address.address.toString().isEmpty) {
            DSToast.show(text: '请选物流地址');
            return;
          }
          param["address"] = address.address;
          param["phone"] = address.phone;
          param["linkman"] = address.linkman;
        } else if (item.productTypeCode == "fresh") {
          //生鲜商品，先按到店模式去赋值地址
          param["address"] = item.event?.address;
          param["phone"] = item.event?.phone;
          param["linkman"] = item.event?.linkman;
          param["provinceName"] = item.event?.provinceName;
          param["provinceCode"] = item.event?.provinceCode;
          param["cityName"] = item.event?.cityName;
          param["cityCode"] = item.event?.cityCode;
          param["areaName"] = item.event?.areaName;
          param["areaCode"] = item.event?.areaCode;
          param["areaCode"] = item.event?.areaCode;
        }
        carts.add(param);
      }
    }

    ///提交支付
    _payController.paySubmit(
        model: ShoppingRequest(
            carts: const JsonEncoder().convert(carts),
            deductBalance: deductBalance,
            vipCouponCodesPram: const JsonEncoder().convert(vipCouponCodesPram)
            // orderCode: "",
            ),
        type: BuyType.shopping,
        callBack: (value) {});
  }

  /// 获取优惠券列表
  Future<void> getVipCoupon(String provinceCode) async {
    final temp = getCoupon('0', _chooseList, provinceCode);
    //转成Map
    dealVioCoupon(await temp);
  }

  ///优惠券转化
  void dealVioCoupon(List<ShoppingCartSubmitResponseEntity> temp) {
    vipCouponList(temp);
    final map = <String, ShoppingCartSubmitResponseEntity>{};
    for (final coupon in temp) {
      final storeCode = coupon.storeCode ?? "";
      if (storeCode != "") {
        map[storeCode] = coupon;
      }
    }
    vipCouponMap(map);
  }

  ///获取物流模板
  Future<List<CartLogisticsTempleEntity>> getLogisticTemples(
      String provinceCode) {
    List<String> productCodes = [];

    ///筛选出物流
    for (final ShoppingCartEntity entity in _chooseList) {
      for (final ShoppingCartItems item in entity.items) {
        if (item.productTypeCode == "logistics") {
          final String code = item.productCode ?? "";
          if (code != "") {
            productCodes.add(code);
          }
        }
      }
    }
    final temple = getLogisticsTemple(productCodes, provinceCode);

    return temple;
  }

  /// 过滤购物车列表,把无法配送的去掉
  void filetCartList() {}
}
