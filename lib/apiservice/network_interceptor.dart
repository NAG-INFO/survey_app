import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart' as getx;

import 'api_service.dart';


class NetworkInterceptor extends QueuedInterceptor {

  var encoder = const JsonEncoder.withIndent("     ");

  RequestInterceptorHandler? requestInterceptorHandler;
  Map<String, dynamic> headerMapToAddInError = <String, dynamic>{};

  NetworkInterceptor();

  @override
  onResponse(Response response, ResponseInterceptorHandler handler) async {
    getx.Get.log(
        "${DateTime.now()} Response: ${encoder.convert(response.data)}");
    return super.onResponse(response, handler);
  }

  @override
  void onRequest(RequestOptions options,
      RequestInterceptorHandler handler) async {
    // If we need to sent header values please uncommend
    // Map<String, dynamic> headerMap = <String, dynamic>{};
    // if (options.uri.toString().contains(ApiConstants.BASE_URL)) {
    //   headerMap["Content-Type"] = "application/json; charset=UTF-8";
    // } else {
    //   headerMap["Content-Type"] = "application/x-www-form-urlencoded; charset=UTF-8";
    // }
    // headerMap["Accept"] = "application/json";
    // headerMap["Cache-Control"] = "no-cache";
    // headerMap.putIfAbsent("User-Agent", () => "PaytronixAPI-$osType $appVersion | PX-App-Version - $appVersion | PX-OS-Version - $osType Version $osVersion");
    // headerMap.putIfAbsent("PX-App-Version", () => appVersion);
    // headerMap.putIfAbsent("PX-OS-Version", () => "$osType Version $osVersion");
    // if (options.uri.toString().contains(ApiConstants.API_URL)) {
    //   await validateCredentials(
    //       options.uri.toString(), options.data, headerMap);
    // }
    //
    // options.headers.addAll(headerMap);


    getx.Get.log("${DateTime.now()} Request URL: ${options.uri.toString()}");
    getx.Get.log("${DateTime.now()} Request Headers: ${encoder.convert(options.headers)}");
    getx.Get.log("${DateTime.now()} Request Query Parameters: ${encoder.convert(
        options.queryParameters)}");
    getx.Get.log(
        "${DateTime.now()} Request Body: ${encoder.convert(options.data)}");
    // headerMapToAddInError = headerMap;
    return super.onRequest(options, handler);
  }


}
