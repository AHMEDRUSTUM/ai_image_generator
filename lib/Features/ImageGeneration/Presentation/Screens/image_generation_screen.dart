import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../Controllers/image_generation_controller.dart';

class ImageGenerationScreen extends ConsumerStatefulWidget {
  const ImageGenerationScreen({super.key});

  @override
  ConsumerState<ImageGenerationScreen> createState() =>
      _ImageGenerationScreenState();
}

class _ImageGenerationScreenState extends ConsumerState<ImageGenerationScreen> {
  final TextEditingController _promptController = TextEditingController();

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // مراقبة حالة الكنترولر
    final imageState = ref.watch(imageGenerationControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("AI Image Generator")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // حقل الإدخال
            TextField(
              controller: _promptController,
              decoration: const InputDecoration(
                hintText: "تخيل صورة واكتب وصفها هنا...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),

            // زر التوليد
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: imageState.isLoading
                    ? null
                    : () {
                        if (_promptController.text.isNotEmpty) {
                          // استدعاء الكنترولر للتنفيذ
                          ref
                              .read(imageGenerationControllerProvider.notifier)
                              .generateImage(_promptController.text);
                        }
                      },
                child: imageState.isLoading
                    ? const CircularProgressIndicator()
                    : const Text("توليد الصورة"),
              ),
            ),
            const SizedBox(height: 32),

            // منطقة عرض النتيجة (تتفاعل تلقائياً مع الحالة)
            Expanded(
              child: imageState.when(
                data: (imageEntity) {
                  if (imageEntity == null) {
                    return const Center(
                      child: Text("ابدأ بكتابة وصف للصورة 🎨"),
                    );
                  }
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      imageEntity.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  );
                },
                error: (error, stack) => Center(
                  child: Text(
                    "حدث خطأ: $error",
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
