import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/features/promets/domain/entities/promet.dart';
import 'package:advanced_gpt/features/promets/domain/repositories/promets.dart';
import 'package:dartz/dartz.dart';

// get promet use case to use in our presentation
class GetPrometUseCase {
  final PrometsRepository repository;

  GetPrometUseCase(this.repository);

  Future<Either<Failure, Promet>> call(String id) {
    return repository.getPromet(id);
  }
}
