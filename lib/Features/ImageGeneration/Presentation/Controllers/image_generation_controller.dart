import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../Domain/Entities/image_entity.dart';
import '../../Domain/UseCases/generate_image_usecase.dart';
import '../../../../Core/Networking/network_provider.dart';

// 1. حقن الـ UseCase
final generateImageUseCaseProvider = Provider<GenerateImageUseCase>((ref) {
  final repository = ref.read(imageRepositoryProvider);
  return GenerateImageUseCase(repository);
});

// 2. تعريف البروفايدر الخاص بالكنترولر
final imageGenerationControllerProvider =
    AsyncNotifierProvider<ImageGenerationController, ImageEntity?>(
      ImageGenerationController.new,
    );

// 3. الكنترولر نفسه
class ImageGenerationController extends AsyncNotifier<ImageEntity?> {
  @override
  Future<ImageEntity?> build() async {
    return null; // الحالة الابتدائية: لا توجد صورة
  }

  Future<void> generateImage(String prompt) async {
    // 1. تغيير الحالة إلى تحميل (Loading)
    state = const AsyncValue.loading();

    // 2. استدعاء الـ UseCase
    final useCase = ref.read(generateImageUseCaseProvider);
    final result = await useCase(prompt);

    // 3. التعامل مع النتيجة (نجاح أو فشل)
    result.fold(
      (failure) {
        // حالة الفشل: نضع الخطأ في الـ State
        state = AsyncValue.error(failure.message, StackTrace.current);
      },
      (imageEntity) {
        // حالة النجاح: نضع البيانات في الـ State
        state = AsyncValue.data(imageEntity);
      },
    );
  }
}
