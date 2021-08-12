
import 'package:com_weclubbing_vicpalm/commons/get_x/get_x.dart';
import 'package:com_weclubbing_vicpalm/commons/logger/logger.dart';
import 'package:com_weclubbing_vicpalm/commons/models/api_client_result.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/agent_details_data_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/models/goods_analysis_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/agent_details/services/agent_details_service.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/models/customer_merchant_list_model_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/member_manager/services/customer_merchant_list_model_service.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/models/subbranch_list_entity.dart';
import 'package:com_weclubbing_vicpalm/routes/subbranch/services/subbranch_service.dart';
import 'package:flutter/foundation.dart';
/// 控制器
class SubbranchController extends GetxController with SubbranchService  {


  final subbranchList = <SubbranchListList>[].obs;
  final searchSubbranchList = <SubbranchListList>[].obs;

  final bd = CYDataBaseProvider();

  void addData(String name){
    bd.addData(TestDataBaseModel(name));
  }

  void getData(){
    dynamic c = bd.dataList;
    dynamic d = bd._dataList;
    print(c);
    print(d);
  }

  /// 构造
  SubbranchController();



  /// 获取商家客户列表
  Future<ApiClientResult<SubbranchListEntity>> getSubbranchListAction(
      {String merchantCode="",
        String index="",
        String limit="",
        String orderBy="",
        String orderValue="",
        int startTime=0,
        int endTime=9999999999999
      }) async {
    try {
      if (index=="1"||index==1){
        subbranchList.clear();
      }
      final result = await getSubbranchListService(merchantCode:merchantCode, index: index,limit: limit,orderBy: orderBy,orderValue: orderValue,startTime: startTime,endTime: endTime);
      print("分店管理列表"+result.toJson().toString());
      ApiClientResult<SubbranchListEntity> model = result;
      final SubbranchListEntity entity = model.data!;

      if (entity.xList!.length > 0){
        subbranchList.addAll(entity.xList!);
        print("clerkList"+subbranchList.toString());
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '分店管理列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<SubbranchListEntity>();
  }


  /// 获取商家客户列表
  Future<ApiClientResult<SubbranchListEntity>> searchSubbranchListAction(
      {String merchantCode="",
        String index="",
        String limit="",
        String orderBy="",
        String orderValue="",
        String searchValue=""
      }) async {
    try {
      if (index=="1"||index==1){
        searchSubbranchList.clear();
      }
      final result = await searchSubbranchListService(merchantCode:merchantCode, index: index,limit: limit,orderBy: orderBy,orderValue: orderValue,searchValue: searchValue);
      print("分店管理列表"+result.toJson().toString());
      ApiClientResult<SubbranchListEntity> model = result;
      final SubbranchListEntity entity = model.data!;

      if (entity.xList!.length > 0){
        searchSubbranchList.addAll(entity.xList!);
        print("clerkList"+searchSubbranchList.toString());
      }

      return result;
    } catch (error, stackTrace) {
      Logger().debug(
        '分店管理列表',
        error: error,
        stackTrace: stackTrace,
      );
    }

    return ApiClientResult<SubbranchListEntity>();
  }





}

class TestDataBaseModel{
  String name;
  TestDataBaseModel(this.name);
}

class CYDataBaseProvider with ChangeNotifier,DiagnosticableTreeMixin{
  List<TestDataBaseModel> _dataList= [];
  List<TestDataBaseModel> get dataList{
    return _dataList;
  }
  void addData(TestDataBaseModel dataModel){//添加数据
    _dataList.add(dataModel);
    notifyListeners();
  }
  void removeData(TestDataBaseModel dataModel){//移除数据
    _dataList.remove(dataModel);
    notifyListeners();
  }
}