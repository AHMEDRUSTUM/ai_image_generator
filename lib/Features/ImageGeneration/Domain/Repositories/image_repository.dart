import 'package:dartz/dartz.dart';
import '../Entities/image_entity.dart';
import '../../../../Core/Errors/failure.dart'; // سننشئ هذا الملف لاحقاً

abstract class ImageRepository {
  // دالة طلب الصورة: إما تعيد "فشل" أو تعيد "صورة"
  Future<Either<Failure, ImageEntity>> generateImage(String prompt);
}
