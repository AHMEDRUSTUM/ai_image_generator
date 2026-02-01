import 'package:dartz/dartz.dart';
import '../../../../Core/Errors/failure.dart';
import '../Entities/image_entity.dart';
import '../Repositories/image_repository.dart';

class GenerateImageUseCase {
  final ImageRepository repository;

  GenerateImageUseCase(this.repository);

  Future<Either<Failure, ImageEntity>> call(String prompt) async {
    return await repository.generateImage(prompt);
  }
}
