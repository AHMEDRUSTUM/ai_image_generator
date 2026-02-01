import 'package:dio/dio.dart';
import 'api_constants.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio);

  // دالة عامة لإرسال طلب POST
  Future<Map<String, dynamic>> post({
    required String endPoint,
    required Map<String, dynamic> data,
    String? token, // الـ Token اختياري هنا وسنمرره لاحقاً
  }) async {
    try {
      // إعداد الـ Headers الخاصة بالطلب
      // إذا مررنا Token نضعه، وإلا نعتمد على الافتراضي
      final options = Options(
        headers: token != null
            ? {ApiConstants.authHeader: "Bearer $token"}
            : null,
      );

      var response = await _dio.post(endPoint, data: data, options: options);

      return response.data;
    } catch (e) {
      // هنا سنقوم بمعالجة الأخطاء لاحقاً (Error Handling)
      rethrow;
    }
  }
}
