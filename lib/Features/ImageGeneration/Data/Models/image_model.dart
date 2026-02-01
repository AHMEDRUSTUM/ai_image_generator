import '../../Domain/Entities/image_entity.dart';

class ImageModel extends ImageEntity {
  const ImageModel({required super.imageUrl});

  // المصنع الذي يحول الـ JSON القادم من OpenAI إلى كائن
  factory ImageModel.fromJson(Map<String, dynamic> json) {
    // OpenAI يعيد مصفوفة من الصور، نأخذ الأولى
    // الهيكل عادة: { "data": [ { "url": "..." } ] }
    return ImageModel(imageUrl: json['data'][0]['url'] ?? '');
  }
}
