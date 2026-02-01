import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import '../../../../Core/Networking/api_service.dart';
import '../../../../Core/Networking/api_constants.dart';
import '../../../../Core/Errors/failure.dart';
import '../../Domain/Repositories/image_repository.dart';
import '../../Domain/Entities/image_entity.dart';
import '../Models/image_model.dart';

class ImageRepositoryImpl implements ImageRepository {
  final ApiService _apiService;

  ImageRepositoryImpl(this._apiService);

  @override
  Future<Either<Failure, ImageEntity>> generateImage(String prompt) async {
    try {
      // 1. تجهيز البيانات للطلب
      final response = await _apiService.post(
        endPoint: ApiConstants.generateImage,
        data: {
          "prompt": prompt,
          "n": 1,
          "size": "1024x1024",
          "model": "dall-e-3", // يفضل تحديد الموديل، دالي-3 هو الأحدث
        },
        // هنا نقرأ المفتاح السري
        token: dotenv.env['OPENAI_API_KEY'],
      );

      // 2. تحويل الرد إلى Model
      final imageModel = ImageModel.fromJson(response);

      // 3. إرجاع النجاح (Right)
      return Right(imageModel);
    } catch (e) {
      // 4. معالجة الأخطاء وإرجاع الفشل (Left)
      if (e is DioException) {
        return Left(ServerFailure("خطأ من السيرفر: ${e.response?.statusCode}"));
      }
      return Left(ServerFailure("خطأ غير متوقع: $e"));
    }
  }
}
