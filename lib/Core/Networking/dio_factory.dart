import 'package:dio/dio.dart';
import 'api_constants.dart';

class DioFactory {
  // نمط Singleton: لضمان عدم إنشاء نسخ متعددة من Dio واستهلاك الذاكرة
  DioFactory._(); // Private Constructor

  static Dio? _dio;

  static Dio getDio() {
    Duration timeOut = const Duration(seconds: 30); // مهلة انتظار 30 ثانية

    if (_dio == null) {
      _dio = Dio();
      _dio!
        ..options.baseUrl = ApiConstants.baseUrl
        ..options.connectTimeout = timeOut
        ..options.receiveTimeout = timeOut
        ..options.headers = {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        };

      // إضافة Interceptors (جواسيس الشبكة)
      // هذا يسمح لنا برؤية الطلبات في الـ Terminal أثناء التطوير
      _dio!.interceptors.add(
        LogInterceptor(
          request: true,
          requestHeader: true,
          requestBody: true,
          responseHeader: true,
          responseBody: true,
          error: true,
        ),
      );
    }

    return _dio!;
  }
}
