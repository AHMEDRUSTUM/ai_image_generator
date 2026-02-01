import 'package:ai_image_generator/Features/ImageGeneration/Data/Repositories/image_repository_impl.dart';
import 'package:ai_image_generator/Features/ImageGeneration/Domain/Repositories/image_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import 'dio_factory.dart';
import 'api_service.dart';

// 1. بروفايدر لنسخة Dio
final dioProvider = Provider<Dio>((ref) {
  return DioFactory.getDio();
});

// 2. بروفايدر لخدمة الـ API (يعتمد على dioProvider)
final apiServiceProvider = Provider<ApiService>((ref) {
  final dio = ref.read(dioProvider);
  return ApiService(dio);
});
final imageRepositoryProvider = Provider<ImageRepository>((ref) {
  final apiService = ref.read(apiServiceProvider);
  return ImageRepositoryImpl(apiService);
});
