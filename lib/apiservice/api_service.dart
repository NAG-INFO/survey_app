import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/services.dart';
import 'package:survey_app/apiservice/network_interceptor.dart';

class NetworkRequest {
  final String apiUrl;
  Map<String, dynamic>? queryParams;
  Map<String, dynamic>? headerMap;
  var requestBody;
  bool? isForSanity;
  bool? isODApi;
  bool? isForAltria;
  bool? isAgeVerification;
  bool? isZipline;
  bool? isBotSolved;

  static const perimeterxPlatform =
      MethodChannel('com.perimeterx.demo/perimeterx');
  static const perimeterxPlatform_android =
      MethodChannel('com.my.app/perimeterx');

  NetworkRequest(
      {required this.apiUrl,
      this.queryParams,
      this.requestBody,
      this.headerMap,
      this.isForSanity = false,
      this.isODApi = false,
      this.isForAltria = false,
      this.isAgeVerification = false,
      this.isBotSolved = false,
      this.isZipline = false});

  Dio _onDio() {
      Dio dio = Dio(
        BaseOptions(
          responseType: ResponseType.json,
          receiveDataWhenStatusError: true,
          connectTimeout: const Duration(seconds: 60),
          // 60s
          receiveTimeout: const Duration(seconds: 60),
          // 60s
          headers: headerMap,
        ),
      );
      dio.interceptors.add(NetworkInterceptor());
      (dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate =
          (client) => HttpClient()
            ..badCertificateCallback =
                (X509Certificate cert, String host, int port) => true;
      return dio;
    }


  void get({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
  }) {
    _onDio().get(apiUrl, queryParameters: queryParams).then((res) {
      if (res.statusCode == 200 || res.statusCode == 201) {
        if (onSuccess != null) {
          onSuccess(res);
        }
      } else {
        DioError error = DioError(
            requestOptions: res.requestOptions,
            response: res,
            type: DioErrorType.badResponse);
        throw (error);
      }
    }).catchError((error) async {
      if (onError != null) {
        if (error is DioError) {
          if (error.response?.statusCode == 520) {
            print(error.message);
          } else if (error.response?.statusCode == 500) {
            print(error.message);
          } else if ((error.response?.statusCode == 403)) {
            print(error.message);
          } else if (error.type == DioErrorType.badResponse) {
            onError(error);
          }
        } else if (error.type == DioErrorType.unknown) {
          onError(_handleError(error));
        } else {
          onError(_handleError(error));
        }
      } else {
        if (error is TypeError || error is FormatException) {
        } else if (error.response?.statusCode == 520) {
          print(error.message);
        } else if (error.response?.statusCode == 500) {
          print(error.message);
        } else {
          print(error.message);
        }
      }
    });
  }

  void post({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
  }) {
    _onDio()
        .post(apiUrl, queryParameters: queryParams, data: (requestBody))
        .then((res) {
      if (res.statusCode == 200 || res.statusCode == 201) {
        if (onSuccess != null) {
          onSuccess(res);
        }
      } else {
        DioError error = DioError(
            requestOptions: res.requestOptions,
            response: res,
            type: DioErrorType.badResponse);
        throw (error);
      }
    }).catchError((error) async {
      if (onError != null) {
        if (error is DioError) {
          if (error.response?.statusCode == 520) {
            print(error.message);
          } else if (error.response?.statusCode == 500) {
            print(error.message);
          } else if ((error.response?.statusCode == 403)) {
            print(error.message);
          } else if (error.type == DioErrorType.badResponse) {
            onError(error);
          }
        } else if (error.type == DioErrorType.unknown) {
          onError(_handleError(error));
        } else {
          onError(_handleError(error));
        }
      } else {
        if (error is TypeError || error is FormatException) {
        } else if (error.response?.statusCode == 520) {
          print(error.message);
        } else if (error.response?.statusCode == 500) {
          print(error.message);
        } else {
          print(error.message);
        }
      }
    });
  }

  void delete({
    Function()? beforeSend,
    Function(dynamic data)? onSuccess,
    Function(dynamic error)? onError,
  }) {
    _onDio().delete(apiUrl, queryParameters: queryParams).then((res) {
      if (res.statusCode == 200 || res.statusCode == 201) {
        if (onSuccess != null) {
          onSuccess(res);
        }
      } else {
        DioError error = DioError(
            requestOptions: res.requestOptions,
            response: res,
            type: DioErrorType.badResponse);
        throw (error);
      }
    }).catchError((error) async {
      if (onError != null) {
        if (error is DioError) {
          if (error.response?.statusCode == 520) {
            print(error.message);
          } else if (error.response?.statusCode == 500) {
            print(error.message);
          } else if ((error.response?.statusCode == 403)) {
            print(error.message);
          } else if (error.type == DioErrorType.badResponse) {
            onError(error);
          }
        } else if (error.type == DioErrorType.unknown) {
          onError(_handleError(error));
        } else {
          onError(_handleError(error));
        }
      } else {
        if (error is TypeError || error is FormatException) {
        } else if (error.response?.statusCode == 520) {
          print(error.message);
        } else if (error.response?.statusCode == 500) {
          print(error.message);
        } else {
          print(error.message);
        }
      }
    });
  }

  String _handleError(DioError error) {
    String? errorDescription = "";

    switch (error.type) {
      case DioErrorType.cancel:
        errorDescription = "Request to API server was cancelled";
        break;
      case DioErrorType.connectionTimeout:
        errorDescription = "Connection timeout with API server";
        break;
      case DioErrorType.connectionError:
        errorDescription =
            "Connection to API server failed due to internet connection";
        break;
      case DioErrorType.receiveTimeout:
        errorDescription = "Receive timeout in connection with API server";
        break;
      case DioErrorType.badResponse:
        errorDescription =
            "Error : ${error.response!.statusCode} - ${error.response!.statusMessage}";

        break;
      case DioErrorType.sendTimeout:
        errorDescription = "Send timeout in connection with API server";
        break;
      case DioErrorType.unknown:
        errorDescription = "${error.error.toString()}";
      case DioExceptionType.badCertificate:
      // TODO: Handle this case.
    }
    return errorDescription;
  }
}
