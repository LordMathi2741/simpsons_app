import 'package:simpsons/common/helpers/dio_helper.dart';

class BaseService{
   final String resourcePath;
   BaseService(this.resourcePath);

   Future<Map<String, dynamic>> get() async {
      final response = await DioHelper.instance.get(resourcePath);
      return response.data as Map<String, dynamic>;
   }

}