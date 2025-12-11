import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/src/cancel_token.dart';
import 'package:swipe_and_type/serviceClass/BaseApiServices.dart';

class NetworkApiService extends BaseApiService {

  final dio = Dio();
  NetworkApiService._();
  static final NetworkApiService _instance = NetworkApiService._();
  static NetworkApiService get instance => _instance;

  @override
  Future postResponse(String url, data, {CancelToken? cancelToken}) async {
    dynamic responseJson;
    try {
      Response response = await dio.post(url,
          cancelToken: cancelToken,
          options: Options(headers: {'Content-Type': 'application/json; charset=UTF-8'}),
          data: jsonEncode(data));
      responseJson = response.data;
    } on SocketException {
      throw Exception();
    }
    return responseJson;
  }
}
