import 'package:dio/dio.dart';

abstract class BaseApiService{
  Future<dynamic> postResponse(String url, dynamic data,{CancelToken? cancelToken});
}