import 'package:dio/dio.dart';
import 'ApiConfigs.dart';

BaseOptions options = new BaseOptions(
  baseUrl: ApiConfigs.API_URL,

  // connectTimeout: 5000,
  // receiveTimeout: 3000,
);
Dio dioInstance = new Dio(options);