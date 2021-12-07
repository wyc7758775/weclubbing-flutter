import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/business_controller/business_card_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/controllers/other_card_details_controller.dart';
import 'package:com_weclubbing_vicpalm/routes/card/models/my_card/business_card_sign_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/card/services/business_service.dart';
import 'package:weclubbing_design/weclubbing_design.dart';

/// 控制器
class BusinessSignController extends GetxController with BusinessCardService {
  /// 初始化
  BusinessSignController();

  /// 控制器
  final _cardDetailController = Get.find<OtherCardDetailsController>();

  ///
  final listScrollController = DSListController<BusinessCardSignListList>();

  ///
  final _businessController = Get.find<BusinessCardController>();

  ///
  final _defaultSign = ''.obs;

  ///
  String get defaultSign => _defaultSign.value;

  ///
  set defaultSign(String value) {
    _defaultSign(value);
  }

  ///
  final _currentSignId = '0'.obs;

  ///
  String get currentSignId => _currentSignId.value;

  ///
  set currentSignId(String value) {
    _currentSignId(value);
  }

  /// 输入的内容
  final _inputSignContext = ''.obs;

  ///
  String get inputSignContext => _inputSignContext.value;

  ///
  set inputSignContext(String value) {
    _inputSignContext(value);
  }

  /// 当前已经选择的模版
  final _currentSignContext = ''.obs;

  ///
  String get currentSignContext => _currentSignContext.value;

  ///
  set currentSignContext(String value) {
    _currentSignContext(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    _currentSignContext(_cardDetailController.signContextLast);
    _currentSignId(_cardDetailController.signContextSelfTableId);
    _defaultSign(_cardDetailController.signContextDefault());
  }

  /// 获取签名列表数据
  Future<DSListRequestNetworkResult<BusinessCardSignListList>> getList(
      int index) async {
    List<BusinessCardSignListList>? _result;
    try {
      _result = await getSignContextList(
        clerkId: _cardDetailController.cardDetails.clerkId ?? '',
      );
    } catch (error) {
      Logger().debug('getList', error: error);
    }

    return DSListRequestNetworkResult<BusinessCardSignListList>(
      data: _result,
      noMore: true,
    );
  }

  ///  切换模版
  void handleChange(BusinessCardSignListList? item, String id) {
    _currentSignId(id);
    _currentSignContext(item?.content ?? _defaultSign.value);
  }

  /// 新增名片模版
  void handleAddSign() async {
    if (_inputSignContext.value.trim() == '') {
      DSToast.show(text: '不能为空');
      return;
    }
    try {
      final _result = await addSignContext(
        content: _inputSignContext.value,
        clerkId: _cardDetailController.cardDetails.clerkId ?? '',
      );
      if (_result != null) {
        _inputSignContext('');
      }
    } catch (error) {
      Logger().debug(
        'addSignContext',
        error: error,
      );
    } finally {
      listScrollController.silentRefresh();
    }
  }

  /// 删除名片
  void handleDeleteSign(String id) async {
    DSDialog.show(
      titleText: '提示',
      messageText: '是否删除该模版',
      onConfirm: () async {
        try {
          final _result = await deleteSignContext(id: id);
          if (_result != null) {
            if (id == _currentSignId.value) {
              _currentSignId('');
            }
          }
        } catch (error) {
          Logger().debug(
            'handleDeleteSign',
            error: error,
          );
        } finally {
          listScrollController.silentRefresh();
        }
      },
    );
  }

  /// 更新最新的模版
  void handleSaveLatestSignContext() async {
    try {
      final _result = await updateLatestSignContext(
        id: _currentSignId.value,
        clerkId: _cardDetailController.cardDetails.clerkId ?? '',
      );
      DSToast.show(text: '更新模版成功！');
      _cardDetailController.getSignLast();
      Get.back<dynamic>();
    } catch (error) {
      Logger().debug(
        'handleSaveLatestSignContext',
        error: error,
      );
    }
  }
}
