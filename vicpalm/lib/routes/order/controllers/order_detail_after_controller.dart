import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/order/models/order_info_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/order/services/order_make_service.dart';
import 'package:weclubbing_design/widgets/dialog/dialog.dart';
import 'package:weclubbing_design/widgets/toast/toast.dart';
import 'package:weclubbing_helper/weclubbing_helper.dart';

import 'order_controller.dart';

/// 订单合并支付
class OrderDetailAfterController extends GetxController with OrderMakeService {
  /// 初始化
  OrderDetailAfterController();

  /// 订单控制器
  final _orderController = Get.find<OrderController>();

  /// 标题
  final _title = '退货退款'.obs;

  ///
  String get title => _title.value;

  ///
  set title(String value) {
    _title(value);
  }

  /// 退货/退款 理由
  final _reasonTitle = '退货理由'.obs;

  ///
  String get reasonTitle => _reasonTitle.value;

  ///
  set reasonTitle(String value) {
    _reasonTitle(value);
  }

  /// 实付金额
  final _finalPrice = 0.obs;

  ///
  int get finalPrice => _finalPrice.value;

  ///
  set finalPrice(int value) {
    _finalPrice(value);
  }

  /// 违约金
  final _damagePrice = 0.obs;

  ///
  int get damagePrice => _damagePrice.value;

  ///
  set damagePrice(int value) {
    _damagePrice(value);
  }

  /// 申请时间
  final _createTime = '0'.obs;

  ///
  String get createTime => _createTime.value;

  ///
  set createTime(String value) {
    _createTime(value);
  }

  /// 理由
  final _reason = ''.obs;

  ///
  String get reason => _reason.value;

  ///
  set reason(String value) {
    _reason(value);
  }

  /// 描述
  final _describe = ''.obs;

  ///
  String get describe => _describe.value;

  ///
  set describe(String value) {
    _describe(value);
  }

  OrderInfoItemsAfterSale? afterSale;

  /// 初始化数据
  @override
  void onInit() {
    super.onInit();
    afterSale = _orderController.orderInfoEntity.items?.first.afterSale;
    if (afterSale != null) {
      getTitle();
      getBaseInfo();
    }
  }

  /// 初始化数据
  void initData() {
    afterSale = _orderController.orderInfoEntity.items?.first.afterSale;
    if (afterSale != null) {
      getTitle();
      getBaseInfo();
    }
  }

  /// 获取当前售后类型
  void getTitle() {
    if (afterSale?.typeCode == 'return_order') {
      _title('退货退款');
      _reasonTitle('退货理由');
    } else {
      _title('仅退款');
      _reasonTitle('退款理由');
    }
  }

  /// 售后基本信息
  void getBaseInfo() {
    OrderInfoItems? orderItems = _orderController.orderInfoEntity.items?.first;
    _reason(afterSale?.title ?? '');
    _describe(afterSale?.description ?? '无');
    _finalPrice(orderItems?.totalPrice);
    // _createTime(afterSale?.createdTime);
    DateTime tempCreateTime =
        DateTime.fromMillisecondsSinceEpoch(afterSale?.createdTime ?? 0);
    _createTime(tempCreateTime.format(format: "yyyy-MM-dd – HH:mm").toString());
    if (orderItems?.typeCode == 'deposit') {
      _damagePrice(orderItems?.damagePrice);
      _finalPrice(
          (orderItems?.totalPrice ?? 0) - (orderItems?.damagePrice ?? 0));
    }
  }

  /// 是否显示售后模块
  bool isShowAfterSale() {
    bool isShow = false;
    if (afterSale != null && afterSale?.status != 6) {
      isShow = true;
    }
    return isShow;
  }

  /// 获取皮脸订单字符串
  String getAfterCode() {
    return afterSale?.code ?? '';
  }

  /// 用户取消申请售后
  void cancelAfter() {
    DSDialog.show(
        titleText: '取消申请',
        messageText: '是否取消申请',
        onConfirm: () async {
          final loadingFn = DSToast.show(type: DSToastType.loading);
          try {
            final _result =
                await cancelComplainOrder(afterSaleCode: getAfterCode());
            // todo: 取消成功之后拉去列表数据 以及刷新当前界面
            if (_result == null) {
              throw '订单状态异常';
            }
            DSToast.show(text: '申请成功');
          } catch (error, stackTrace) {
            DSToast.show(text: error.toString());
            Logger().debug(
              'afterOrder',
              error: error,
              stackTrace: stackTrace,
            );
          } finally {
            // listController?.refresh();
            await loadingFn();
          }
        });
  }
}
