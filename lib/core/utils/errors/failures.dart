import 'package:dio/dio.dart';

abstract class Failure {
  final String message;
  const Failure(this.message);
}

class ServerFailure extends Failure {
  ServerFailure(super.message);

  factory ServerFailure.fromDioError(DioException dioError) {
    switch (dioError.type) {
      case DioExceptionType.connectionTimeout:
        return ServerFailure("Connection timeout with API Server");

      case DioExceptionType.sendTimeout:
        return ServerFailure("Send timeout with API Server");

      case DioExceptionType.receiveTimeout:
        return ServerFailure("Receive timeout with API Server");

      case DioExceptionType.badResponse:
        return ServerFailure.fromResponse(
          dioError.response?.statusCode,
          dioError.response?.data,
        );

      case DioExceptionType.cancel:
        return ServerFailure("Request to API Server was canceled");

      case DioExceptionType.connectionError:
        return ServerFailure("No Internet Connection");

      case DioExceptionType.badCertificate:
        return ServerFailure("Bad certificate received from server");

      case DioExceptionType.unknown:
      default:
        if (dioError.message?.contains("SocketException") ?? false) {
          return ServerFailure("No Internet Connection");
        }
        return ServerFailure("Unexpected error, please try again!");
    }
  }

  factory ServerFailure.fromResponse(int? statusCode, dynamic data) {
    if (statusCode == null) {
      return ServerFailure("Unexpected error, please try again!");
    }

    if (statusCode == 400 || 
        statusCode == 401 || 
        statusCode == 403 ||  
        statusCode == 422) {
      return ServerFailure(data['error'] ['message']);
    }
     if (statusCode == 404) {
      return ServerFailure("Method Not Found");
    }

    if (statusCode == 500) {
      return ServerFailure("Internal Server Error, please try later");
    }

    return ServerFailure("Oops! Something went wrong, please try again");
  }
}
