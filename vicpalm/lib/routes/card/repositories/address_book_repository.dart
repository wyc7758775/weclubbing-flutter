import 'package:com_weclubbing_vicpalm/commons/api_client/api_client.dart';
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

part 'address_book_repository.g.dart';

///请求
class AddressBookRepository extends _AddressBookApis {
  ///构造
  AddressBookRepository() : super(ApiClient());
}

///购物车相关接口
@RestApi()
abstract class AddressBookApis {
  ///构造
  factory AddressBookApis(Dio dio) = _AddressBookApis;
}
