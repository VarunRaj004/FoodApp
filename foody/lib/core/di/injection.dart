import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

final getIT = GetIt.instance;

void setupDependencies() {
  getIT.registerSingleton<Dio>(
    Dio(BaseOptions(
      baseUrl:'http://localhost:3000/api/v1',
      connectTimeout: const Duration(seconds :30),
      receiveTimeout: const Duration(seconds :30),
      contentType: "application/json",
    )),
  );
}