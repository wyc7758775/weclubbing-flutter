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
  final _currentSignId = ''.obs;

  ///
  String get currentSignId => _currentSignId.value;

  ///
  set currentSignId(String value) {
    _currentSignId(value);
  }

  /// 初始化
  @override
  void onInit() {
    super.onInit();
    _defaultSign(_businessController.signContextDefault());
  }

  ///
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

  /// 选择模版
  void handleChange(String id) {
    _currentSignId(id);
  }
}
