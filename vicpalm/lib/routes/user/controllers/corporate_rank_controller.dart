import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/routes/address/services/address_service.dart';
import 'package:com_weclubbing_vicpalm/routes/user/models/corporate/corporate_rank_response_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/user/services/corporate_service.dart';
import 'package:weclubbing_design/widgets/picker/picker.dart';

class CorporateController extends GetxController
    with AddressService, CorporateService {
  CorporateController();

  /// 城市选择器数据
  final _cityData = <DSPickerCascadeDataItem>[].obs;

  ///
  List<DSPickerCascadeDataItem> get cityData => _cityData;

  ///
  set cityData(List<DSPickerCascadeDataItem> data) {
    _cityData.addAll(data);
  }

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    initData();
  }

  /// 初始化城市列表
  Future<void> initData() async {
    //初始化城市列表
    await getCityList();
    // _freeCity(cityList);
    //获取城市级联列表
    cityData = await getCityChildren();
  }

  Future<List<CorporateRankResponseEntity>> getcorporateranklist(
      {int? index, String? orderBy, int? limit}) async {
    final temp = await getCorporateList(
      index: index,
      orderBy: orderBy,
      limit: limit,
    );
    return temp;
  }
}
