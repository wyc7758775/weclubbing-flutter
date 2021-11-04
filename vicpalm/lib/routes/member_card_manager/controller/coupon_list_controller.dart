import 'dart:async';

import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/coupon_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/member_card_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/recharge_cpopon_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/models/record_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/coupon_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/member_card_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_card_manager/services/record_list_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/services/subbranch_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/user_service.dart';
import 'package:flutter/foundation.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';

/// 控制器
class CouponListController extends GetxController with CouponListService {
  final couponList = <CouponList>[].obs;
  final couponList2 = <CouponList>[].obs;
  final couponList3 = <CouponList>[].obs;
  final couponListRulesShowOrNotArr = <bool>[].obs;
  final couponListRulesShowOrNotArr2 = <bool>[].obs;
  final couponListRulesShowOrNotArr3 = <bool>[].obs;
  final recordListLength = 0.obs;
  final selectedModelID = "".obs;
  final selectedModel = CouponList().obs;

  /// 构造
  CouponListController();

  ///  优惠券列表
  Future<ApiClientResult<CouponEntity>> getCouponListAction({
    String userCode = "",
    String storeCode = "",
    int index = 1,
    int limit = 20,
    String status = "",
  }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), () {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      if (index == "1" || index == 1) {
        couponList.clear();
        couponListRulesShowOrNotArr.clear();
      }
      final result = await getCouponListService(
          userCode: userCode,
          index: index,
          limit: limit,
          storeCode: storeCode,
          status: status);
      _toastCancel();
      print("优惠券列表" + result.toJson().toString());
      ApiClientResult<CouponEntity> model = result;
      final CouponEntity entity = model.data!;

      if (entity.xList!.length > 0) {
        couponList.addAll(entity.xList as List<CouponList>);
        for (int i = 0; i < couponList.length; i++) {
          couponListRulesShowOrNotArr.add(false);
        }
        print("clerkList$couponList");
      } else {
        DSToast.show(text: index == 1 ? "暂无数据" : "没有更多数据了");
      }

      return result;
    } catch (error, stackTrace) {
      _toastCancel();
      Logger().debug(
        '优惠券列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CouponEntity>();
  }

  ///  优惠券列表
  Future<ApiClientResult<CouponEntity>> getCouponListAction2({
    String userCode = "",
    String storeCode = "",
    int index = 1,
    int limit = 20,
    String status = "",
  }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), () {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      if (index == "1" || index == 1) {
        couponList2.clear();
        couponListRulesShowOrNotArr2.clear();
      }
      final result = await getCouponListService(
          userCode: userCode,
          index: index,
          limit: limit,
          storeCode: storeCode,
          status: status);
      _toastCancel();
      print("优惠券列表" + result.toJson().toString());
      ApiClientResult<CouponEntity> model = result;
      final CouponEntity entity = model.data!;

      if (entity.xList!.length > 0) {
        couponList2.addAll(entity.xList as List<CouponList>);
        for (int i = 0; i < couponList2.length; i++) {
          couponListRulesShowOrNotArr2.add(false);
        }
        print("clerkList$couponList2");
      } else {
        DSToast.show(text: index == 1 ? "暂无数据" : "没有更多数据了");
      }

      return result;
    } catch (error, stackTrace) {
      _toastCancel();
      Logger().debug(
        '优惠券列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CouponEntity>();
  }

  ///  优惠券列表
  Future<ApiClientResult<CouponEntity>> getCouponListAction3({
    String userCode = "",
    String storeCode = "",
    int index = 1,
    int limit = 20,
    String status = "",
  }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), () {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      if (index == "1" || index == 1) {
        couponList3.clear();
        couponListRulesShowOrNotArr3.clear();
      }
      final result = await getCouponListService(
          userCode: userCode,
          index: index,
          limit: limit,
          storeCode: storeCode,
          status: status);
      _toastCancel();
      print("优惠券列表" + result.toJson().toString());
      ApiClientResult<CouponEntity> model = result;
      final CouponEntity entity = model.data!;

      if (entity.xList!.length > 0) {
        couponList3.addAll(entity.xList as List<CouponList>);
        for (int i = 0; i < couponList3.length; i++) {
          couponListRulesShowOrNotArr3.add(false);
        }
        print("clerkList$couponList3");
      } else {
        DSToast.show(text: index == 1 ? "暂无数据" : "没有更多数据了");
      }

      return result;
    } catch (error, stackTrace) {
      _toastCancel();
      Logger().debug(
        '优惠券列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<CouponEntity>();
  }

  ///  获取用户可用的预充值优惠券列表
  Future<ApiClientResult<List<CouponList>>>
      getcheckPreChangeReturnCouponListAction({
    String userCode = "",
    String storeCode = "",
    String price = "",
  }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), () {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      // if (index=="1"||index==1){
      couponList.clear();
      //   couponListRulesShowOrNotArr.clear();
      // }
      final result = await getcheckPreChangeReturnCouponListService(
          userCode: userCode, storeCode: storeCode, price: price);
      _toastCancel();
      print("获取用户可用的预充值优惠券列表" + result.toJson().toString());
      ApiClientResult<List<CouponList>> model = result;
      final List<CouponList> entityList = model.data!;

      if (entityList.length > 0) {
        couponList.addAll(entityList as List<CouponList>);
        for (int i = 0; i < couponList.length; i++) {
          couponListRulesShowOrNotArr.add(false);
          if (couponList[i].id == selectedModelID.value) {
            selectedModel(couponList[i]);
          }
        }
        print("clerkList$couponList");
      } else {
        DSToast.show(text: "暂无数据");
      }

      return result;
    } catch (error, stackTrace) {
      _toastCancel();
      Logger().debug(
        '获取用户可用的预充值优惠券列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<List<CouponList>>();
  }

  ///  获取用户可用的预充值优惠券列表
  Future<ApiClientResult<List<CouponList>>>
      getcheckPreChangeReturnCouponListSKUAction({
    required String userCode,
    required String storeCode,
    required String eventCode,
    required String onshelfCode,
    required String properties,
    required String productCode,
    required String number,
    required String provinceCode,
  }) async {
    final _toastCancel = DSToast.show(type: DSToastType.loading, text: '请稍后……');
    Timer(Duration(seconds: 2), () {
      print("2秒后执行");
      _toastCancel();
    });
    try {
      // if (index=="1"||index==1){
      couponList.clear();
      //   couponListRulesShowOrNotArr.clear();
      // }
      final result = await getcheckPreChangeReturnCouponListSKUService(
        userCode: userCode,
        storeCode: storeCode,
        eventCode: eventCode,
        onshelfCode: onshelfCode,
        productCode: productCode,
        properties: properties,
        number: number,
        provinceCode: provinceCode
      );
      _toastCancel();
      print("获取用户可用的预充值优惠券列表" + result.toJson().toString());
      ApiClientResult<List<CouponList>> model = result;
      final List<CouponList> entityList = model.data!;

      if (entityList.length > 0) {
        couponList.addAll(entityList as List<CouponList>);
        for (int i = 0; i < couponList.length; i++) {
          couponListRulesShowOrNotArr.add(false);
          if (couponList[i].id == selectedModelID.value) {
            selectedModel(couponList[i]);
          }
        }
        print("clerkList$couponList");
      } else {
        DSToast.show(text: "暂无数据");
      }

      return result;
    } catch (error, stackTrace) {
      _toastCancel();
      Logger().debug(
        '获取用户可用的预充值优惠券列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<List<CouponList>>();
  }
}
