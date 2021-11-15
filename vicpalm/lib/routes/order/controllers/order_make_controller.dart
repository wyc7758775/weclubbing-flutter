import 'dart:convert';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/controllers/address_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/address/models/customer_address.dart';
import 'package:com_weclubbing_vicpalm/routes/app/controllers/app_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/constants/page_keys.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/controllers/shopping_cart_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/goods_coupons_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/goods/models/shopping_cart_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/cart_logistics_temple_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/cart_submit_price_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/shopping_cart_submit_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/controllers/pay_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/payment/models/buy_type_all/shopping_request.dart';
import 'package:com_weclubbing_vicpalm/routes/user/widgets/payment_password_dailog.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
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
  Future<void> init() async {
    ///监听地址，如果地址变化则刷新物流和vip优惠券
    ever<CustomerAddress>(_addressController.customerAddressObs, (value) {
      final provinceCode = value.provinceCode ?? "";
      getLogisticTemples(provinceCode);
      getVipCoupon(provinceCode);
    });

    ///监听物流模板变化后刷新一次
    _logisticsTemple.listen((p0) {
      final provinceCode = _addressController.customerAddress.provinceCode;
      getVipCoupon(provinceCode!);
    });
  }

  final _payController = Get.put(PayController());

  ///
  final _addressController = Get.find<AddressController>();

  ///
  final _appController = Get.find<AppController>();

  ///购物车控制器
  final _shoppingCartController = Get.find<ShoppingCartController>();

  /// 是否使用会员卡充值抵扣
  final _useDiscount = false.obs;

  /// 是否使用会员卡充值抵扣
  bool get useDiscount => _useDiscount.value;

  /// 是否使用会员卡充值抵扣
  set useDiscount(bool value) {
    _useDiscount(value);
  }

  ///是否需要物流地址
  final _useLogistics = false.obs;

  /// 是否需要物流地址
  bool get useLogistics => _useLogistics.value;

  /// 是否需要物流地址
  set useLogistics(bool value) {
    _useLogistics(value);
  }

  ///购物车信息
  final _chooseList = <ShoppingCartEntity>[].obs;

  ///物流模板信息
  final _logisticsTemple = <String, CartLogisticsTempleEntity>{}.obs;

  ///取值
  Map<String, CartLogisticsTempleEntity> get logisticsTemple =>
      _logisticsTemple;

  ///取值
  List<ShoppingCartEntity> get chooseList => _chooseList;

  ///vip 优惠券
  final _vipCouponList = <ShoppingCartSubmitResponseEntity>[].obs;

  ///把vip 优惠券传以企业code为key的map
  final _vipCouponMap = <String, ShoppingCartSubmitResponseEntity>{}.obs;

  ///取值
  Map<String, ShoppingCartSubmitResponseEntity> get vipCouponMap =>
      _vipCouponMap;

  ///允许抵扣的金额
  final _allowDeductionBalance = 0.obs;

  /// 允许抵扣的金额
  int get allowDeductionBalance => _allowDeductionBalance.value;

  ///把全部价格加上去
  final _totalPriceMap = <String, CartSubmitPriceEntity>{}.obs;

  ///取值
  Map<String, CartSubmitPriceEntity> get totalPriceMap => _totalPriceMap;

  ///把全部价格加上去
  final totalFinalPriceMap = CartSubmitPriceEntity().obs;

  ///赋值
  set chooseList(List<ShoppingCartEntity> shoppingCartResponse) {
    _chooseList.clear();
    for (final temp in shoppingCartResponse) {
      _chooseList.add(ShoppingCartEntity().fromJson(temp.toJson()));
    }
    for (final ShoppingCartEntity entity in _chooseList) {
      double totalDiscount = 0;
      double totalPrice = 0;
      double totalOrigin = 0;
      for (final ShoppingCartItems item in entity.items) {
        if (item.productTypeCode == "logistics") {
          entity.logisticsItems.add(item);
          _useLogistics(true);
        } else if (item.productTypeCode == "service") {
          entity.serviceItems.add(item);
        } else if (item.productTypeCode == "virtual") {
          entity.virtualItems.add(item);
          _useLogistics(true);
        } else if (item.productTypeCode == "deposit") {
          entity.depositItems.add(item);
          _useLogistics(true);
        } else if (item.productTypeCode == "fresh") {
          entity.freshItems.add(item);
        }
        final int price = item.price as int;
        final number = item.num ?? "1";
        totalOrigin = totalOrigin + price * int.parse(number);
        final discount = item.coupons ?? <GoodsCouponsEntity>[];
        totalDiscount = calculateDiscount(discount, int.parse(number));
      }
      final storeCode = entity.storeCode ?? "";
      if (storeCode != "") {
        final submitPrice = CartSubmitPriceEntity();
        submitPrice.totalDamage = 0;
        submitPrice.totalDiscount = totalDiscount;
        submitPrice.totalLogistics = 0;
        submitPrice.totalOrigin = totalOrigin;
        submitPrice.totalPrice = totalOrigin - totalDiscount;
        submitPrice.vipDicount = 0;
        submitPrice.vipBalance = 0;
        _totalPriceMap[storeCode] = submitPrice;
      }
    }
    calculateFinal();
    // _chooseList(shoppingCartResponse);
  }

  ///第一次初始化
  void initData() {
    final provinceCode = _addressController.customerAddress.provinceCode ?? "";
    if (provinceCode != "") {
      getLogisticTemples(provinceCode);
    }
    getVipCoupon(provinceCode);
  }

  ///购物车参数提交
  void submitCart() {
    ///购物车参数
    final List<dynamic> carts = <dynamic>[];

    /// 会员优惠券vipCouponCodesPram
    final List<dynamic> vipCouponCodesPram = <dynamic>[];

    ///是否使用充值券,而且充值卷要大于0
    final deductBalance = useDiscount && allowDeductionBalance > 0 ? 1 : 0;

    final address = _addressController.customerChooseAddress;

    int noLogistics = 0;

    ///遍历商品
    for (final ShoppingCartEntity entity in _chooseList) {
      for (final ShoppingCartItems item in entity.items) {
        Map<String, dynamic> param = <String, dynamic>{};

        final productCode = item.productCode ?? "";
        final delivery = _logisticsTemple[productCode]?.delivery ?? false;

        ///如果是物流，且不配送，就continue
        if (item.productTypeCode == "logistics") {
          if (_logisticsTemple[productCode] != null && !delivery) {
            //添加提醒
            noLogistics++;
            continue;
          }
        }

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

        if (scode != "" &&
            _vipCouponMap[scode] != null &&
            _vipCouponMap[scode]?.couponPrice != null) {
          final couponPrice = _vipCouponMap[scode]?.couponPrice ?? 0;
          if (couponPrice != 0) {
            final Map<String, dynamic> vipCouponCodes = <String, dynamic>{};
            vipCouponCodes["storeCode"] = scode;
            vipCouponCodes["vipCouponCodes"] =
                _vipCouponMap[scode]?.currentUseVipCouponCodes ?? [];

            vipCouponCodesPram.add(vipCouponCodes);
          }
        }

        ///筛选出物流
        if (item.productTypeCode == "logistics") {
          /// 这里还要排查物流模板是否支持物流
          if (address.phone == null ||
              address.phone.toString().isEmpty ||
              address.linkman == null ||
              address.linkman.toString().isEmpty ||
              address.provinceCode == null ||
              address.provinceCode.toString().isEmpty ||
              address.cityCode == null ||
              address.cityCode.toString().isEmpty ||
              address.address == null ||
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
          param["address"] = item.eventAddr;
          param["lat"] = item.eventLat;
          param["lng"] = item.eventLng;
        } else if (item.productTypeCode == "virtual") {
          //虚拟商品
          if (address.phone == null ||
              address.phone.toString().isEmpty ||
              address.linkman == null ||
              address.linkman.toString().isEmpty ||
              address.address == null ||
              address.address.toString().isEmpty) {
            DSToast.show(text: '请选物流地址');
            return;
          }
          param["address"] = address.address;
          param["phone"] = address.phone;
          param["linkman"] = address.linkman;
        } else if (item.productTypeCode == "deposit") {
          //定金商品
          if (address.phone == null ||
              address.phone.toString().isEmpty ||
              address.linkman == null ||
              address.linkman.toString().isEmpty ||
              address.address == null ||
              address.address.toString().isEmpty) {
            DSToast.show(text: '请选物流地址');
            return;
          }
          param["address"] = address.address;
          param["phone"] = address.phone;
          param["linkman"] = address.linkman;
        } else if (item.productTypeCode == "fresh") {
          //生鲜商品，先按到店模式去赋值地址
          //到店商品
          param["address"] = item.eventAddr;
          param["lat"] = item.eventLat;
          param["lng"] = item.eventLng;
        }
        carts.add(param);
      }
    }

    final cartsStr = const JsonEncoder().convert(carts);
    final vipCouponCodesPramStr =
        const JsonEncoder().convert(vipCouponCodesPram);

    ///存在不配送的商品
    if (noLogistics > 0) {
      if (noLogistics == carts.length) {
        DSDialog.show(
            titleText: "支付提醒",
            messageText: "所有商品无法配送，因为所选收货地址不在商家设定配送区域内，请重新选择收货地址后再进行支付",
            confirmText: "确定",
            onConfirm: () {});
      } else {
        DSDialog.show(
            titleText: "支付提醒",
            messageText:
                "有${noLogistics}个商品无法配送，因为所选收货地址不在商家设定配送区域内,继续支付将忽略不配送商品",
            confirmText: "继续支付",
            onConfirm: () {
              cartPay(cartsStr, vipCouponCodesPramStr, deductBalance);
            });
      }
    } else {
      cartPay(cartsStr, vipCouponCodesPramStr, deductBalance);
    }
  }

  ///提交支付
  void cartPay(String carts, String vipCouponCodesPram, int deductBalance) {
    if (deductBalance == 1) {
      PaymentPassword.show(
          message: "请输入支付密码",
          result: (value, pin) {
            final String password = pin;
            if (value && password != "") {
              final rsaPK = _appController.computedRSAPublicKey;
              _payController.paySubmit(
                  model: ShoppingRequest(
                    carts: carts,
                    deductBalance: deductBalance,
                    vipCouponCodesPram: vipCouponCodesPram,
                    password: rsaPK!.encrypt(password),
                  ),
                  type: BuyType.shopping,
                  callBack: (value) {
                    ////刷新购物车列表
                    _shoppingCartController.listController.refresh();
                    if (value) {
                      Get.toNamed<dynamic>(GoodsPageKeys.paySuccess);
                    }
                  });
            } else {
              DSToast.show(text: '密码错误');
            }
          });
    } else {
      _payController.paySubmit(
          model: ShoppingRequest(
              carts: carts,
              deductBalance: deductBalance,
              vipCouponCodesPram: vipCouponCodesPram),
          type: BuyType.shopping,
          callBack: (value) {
            ////刷新购物车列表
            _shoppingCartController.listController.refresh();
            if (value) {
              Get.toNamed<dynamic>(GoodsPageKeys.paySuccess);
            }
          });
    }
  }

  /// 获取优惠券列表
  Future<void> getVipCoupon(String provinceCode) async {
    final temp = getCoupon(
        '0', _chooseList, provinceCode, _vipCouponMap, logisticsTemple);
    //转成Map
    dealVipCoupon(await temp);
  }

  ///优惠券转化
  void dealVipCoupon(List<ShoppingCartSubmitResponseEntity> temp) {
    _vipCouponList(temp);
    final map = <String, ShoppingCartSubmitResponseEntity>{};
    for (final coupon in temp) {
      final storeCode = coupon.storeCode ?? "";
      if (storeCode != "") {
        map[storeCode] = coupon;

        ///赋值优惠价格
        double price = map[storeCode]?.couponPrice!.toDouble() ?? 0; //确定非空后才用叹号

        if (_totalPriceMap[storeCode] != null) {
          _totalPriceMap[storeCode]!.vipDicount = price; //确定非空后才用叹号
        }
      }
    }
    _vipCouponMap(map);

    ///总价重新计算
    calculateTotalPrice();
  }

  ///点击跳转选择后返回优惠券选着
  void dealVipCouponSelected(ShoppingCartSubmitResponseEntity choose) {
    final storeCode = choose.storeCode ?? "";
    final map = _vipCouponMap;
    if (storeCode != "") {
      map[storeCode] = choose;
      _vipCouponMap(map);
      //刷新优惠券列表
      final provinceCode =
          _addressController.customerChooseAddress.provinceCode ?? "";
      getVipCoupon(provinceCode);
    }
  }

  ///获取物流模板
  Future<void> getLogisticTemples(String provinceCode) async {
    List<String> productCodes = [];
    final Map<String, ShoppingCartItems> logisticsItems = {};

    ///筛选出物流
    for (final ShoppingCartEntity entity in _chooseList) {
      for (final ShoppingCartItems item in entity.items) {
        final String storeCode = entity.storeCode ?? "";
        if (item.productTypeCode == "logistics") {
          final String code = item.productCode ?? "";
          if (code != "") {
            productCodes.add(code);
            logisticsItems[code] = item;
            logisticsItems[code]!.storeCode = storeCode;
          }
        }
      }
    }
    final temple = getLogisticsTemple(productCodes, provinceCode);
    _logisticsTemple(filetCartLogisticList(await temple, logisticsItems));
  }

  /// 把物流价格遍历赋值,以productCode存储成map
  Map<String, CartLogisticsTempleEntity> filetCartLogisticList(
      List<CartLogisticsTempleEntity> temples,
      Map<String, ShoppingCartItems> items) {
    final templesDeal = <String, CartLogisticsTempleEntity>{};

    final totalLogistics = <String, double>{};

    ///把物流价格和是否配送都赋值进去
    for (final temple in temples) {
      final code = temple.productCode ?? "";

      if (code != "") {
        final item = items[temple.productCode];
        if (item != null) {
          templesDeal[code] = calculateCartLogistic(temple, item);
        }
        final storeCode = item!.storeCode ?? "";
        if (storeCode != "" && templesDeal[code] != null) {
          final price = templesDeal[code]!.deliveryPrice ?? 0; //确定非空后才用叹号
          if (totalLogistics[storeCode] != null) {
            totalLogistics[storeCode] =
                totalLogistics[storeCode]! + price; //确定非空后才用叹号
          } else {
            totalLogistics[storeCode] = price;
          }
        }
      }
    }

    ///重新赋值物流总价
    totalLogistics.forEach((key, value) {
      if (_totalPriceMap[key] != null) {
        _totalPriceMap[key]!.totalLogistics = value;
      } else {
        _totalPriceMap[key] = CartSubmitPriceEntity();
        _totalPriceMap[key]!.totalLogistics = value;
      }
    });

    ///总价重新计算
    calculateTotalPrice();

    return templesDeal;
  }

  ///计算物流费用
  CartLogisticsTempleEntity calculateCartLogistic(
      CartLogisticsTempleEntity temple, ShoppingCartItems item) {
    final templeCalculate = temple;

    ///是否支持配送
    bool? delivery = false;

    ///配送总价
    double? deliveryPrice = 0;

    if (templeCalculate.areaType == 1) {
      //包邮
      delivery = true;
      deliveryPrice = 0;
    } else if (templeCalculate.areaType == 2) {
      //付费
      delivery = true;
      deliveryPrice = templeCalculate.basicPrice as double;
      final logisticsTemple = templeCalculate.logisticsTemple;
      final chargeType = logisticsTemple?.chargeType;

      final weight = item.weight ?? 1;
      final num = item.num as int;
      final basicPrice = templeCalculate.basicPrice as int;
      final freePostageNum = templeCalculate.freePostageNum ?? 0;
      final proBasicNum = templeCalculate.proBasicNum ?? 0;
      final increaseNum = templeCalculate.increaseNum ?? 0;
      final increasePrice = templeCalculate.increasePrice as int;

      if (chargeType == 1) {
        //按重量
        final total = num * weight;
        //判断是否满件包邮
        if (freePostageNum > 0 && total >= freePostageNum) {
          delivery = true;
          deliveryPrice = 0;
        } else if (weight * num > proBasicNum && increaseNum > 0) {
          final increase =
              ((weight * num - proBasicNum) / increaseNum) * increasePrice;
          deliveryPrice = basicPrice + increase;
          delivery = true;
        } else {
          delivery = false;
        }
      } else if (chargeType == 2) {
        //按件
        final num = item.num as int;
        final freePostageNum = templeCalculate.freePostageNum ?? 0;
        if (freePostageNum > 0 && num >= freePostageNum) {
          delivery = true;
          deliveryPrice = 0;
        } else if (increaseNum > 0) {
          final increase = (num - proBasicNum) / increaseNum * increasePrice;
          deliveryPrice = basicPrice + increase;
          delivery = true;
        }
      } else {
        delivery = false;
        deliveryPrice = 0;
      }
    } else {
      delivery = false;
      deliveryPrice = 0;
    }

    ///赋值进去
    templeCalculate.delivery = delivery;
    templeCalculate.deliveryPrice = deliveryPrice;

    return templeCalculate;
  }

  ///计算总价,物流/vip计算后重新计算一次
  ///物流和vip已经在其他地方计算了，这里只计算总价
  void calculateTotalPrice() {
    final mapPrice = <String, CartSubmitPriceEntity>{};
    totalPriceMap.forEach((key, value) {
      mapPrice[key] = value;
    });

    for (final ShoppingCartEntity entity in _chooseList) {
      double totalDiscount = 0;
      double totalOrigin = 0;
      final storeCode = entity.storeCode ?? "";

      ///过滤掉不配送的价格
      for (final ShoppingCartItems item in entity.items) {
        if (item.productTypeCode == "logistics") {
          final logistics =
              _logisticsTemple[item.productCode] ?? CartLogisticsTempleEntity();
          if (logistics.productCode != null) {
            //如果不配送，就过滤掉
            if (logistics.delivery == false) {
              continue;
            }
          }
        }
        final int price = item.price as int;
        final number = int.parse(item.num ?? "1");
        totalOrigin = totalOrigin + price * number;
        final discount = item.coupons ?? <GoodsCouponsEntity>[];
        totalDiscount += calculateDiscount(discount, number);
      }

      if (storeCode != "") {
        if (mapPrice[storeCode] != null) {
          final vipDiscount = mapPrice[storeCode]!.vipDicount ?? 0;
          final totalLogistics = mapPrice[storeCode]!.totalLogistics ?? 0;
          mapPrice[storeCode]!.totalDiscount = totalDiscount;
          mapPrice[storeCode]!.totalOrigin = totalOrigin;
          mapPrice[storeCode]!.totalPrice =
              totalOrigin - totalDiscount - vipDiscount + totalLogistics;
        } else {
          mapPrice[storeCode] = CartSubmitPriceEntity();
          const vipDiscount = 0;
          const totalLogistics = 0;
          mapPrice[storeCode]!.totalDiscount = totalDiscount;
          mapPrice[storeCode]!.totalOrigin = totalOrigin;
          mapPrice[storeCode]!.totalPrice =
              totalOrigin - totalDiscount - vipDiscount + totalLogistics;
        }
      }
    }

    ///计算允许抵扣的金额
    ///_allowDeductionBalance
    int balance = 0;
    _vipCouponMap.forEach((key, value) {
      final preChangeInfo = value.preChangeInfo;
      if (preChangeInfo.allowDeductionBalance != null &&
          preChangeInfo.allowDeductionBalance != 0) {
        balance += preChangeInfo.allowDeductionBalance!;
      }
    });
    _allowDeductionBalance(balance);
    _totalPriceMap(mapPrice);
    calculateFinal();
  }

  ///计算最终价格
  void calculateFinal() {
    final totalFinal = CartSubmitPriceEntity();
    double totalOrigin = 0;
    double totalLogistics = 0;
    double totalDiscount = 0;
    double vipDicount = 0;
    double totalPrice = 0;
    _totalPriceMap.forEach((key, value) {
      totalOrigin += value.totalOrigin!;
      totalLogistics += value.totalLogistics!;
      totalDiscount += value.totalDiscount!;
      vipDicount += value.vipDicount!;
      totalPrice += value.totalPrice!;
    });
    totalFinal.totalOrigin = totalOrigin;
    totalFinal.totalLogistics = totalLogistics;
    totalFinal.totalDiscount = totalDiscount;
    totalFinal.vipDicount = vipDicount;
    totalFinal.totalPrice = totalPrice;
    totalFinalPriceMap(totalFinal);
  }

  ///计算折扣
  double calculateDiscount(List<GoodsCouponsEntity> discounts, int buyNum) {
    double zeKou = 0;
    if (discounts.isNotEmpty) {
      for (var list in discounts) {
        var num = 1;
        if (list.operation == "add") {
          num = 1;
        } else if (list.operation == "add_and_multiply" && buyNum != 0) {
          num = buyNum;
        }
        // value非空  空的肯定是接口问题
        zeKou = zeKou + list.value! * num;
      }
      zeKou = zeKou;
    }
    return zeKou;
  }
}
