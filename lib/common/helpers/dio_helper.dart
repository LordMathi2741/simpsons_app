import 'package:dio/dio.dart';

class DioHelper{
  static final DioHelper _instance = DioHelper._internal();
  factory DioHelper() => _instance;
  late final Dio dio;
  DioHelper._internal(){
    BaseOptions options = BaseOptions(
      baseUrl: "https://thesimpsonsapi.com/api/",
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      }
    );
    dio = Dio(options);
    dio.interceptors.add(InterceptorsWrapper(
       onRequest: (options,handler){
         return handler.next(options);
       },
      onResponse: (response,handler){
         return handler.next(response);
      },
      onError:(error,handler){
        return handler.next(error);
       }
    ));
  }
  static Dio get instance => _instance.dio;
}