import 'package:dio/dio.dart';

class CustomDio {
  final Dio dio;
  CustomDio()
      : dio = Dio(
          BaseOptions(
            baseUrl: 'https://viacep.com.br/ws/',
          ),
        );
}