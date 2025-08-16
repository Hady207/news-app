import 'package:dio/dio.dart';

@module 
abstract class AppModule {

@singleton
Dio getDio() => Dio();

}