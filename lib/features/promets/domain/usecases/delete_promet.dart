import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/features/promets/domain/repositories/promets.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/result/success.dart';

// delete promet use case to use in our presentation
class DeletePrometUseCase {
  final PrometsRepository repository;

  DeletePrometUseCase(this.repository);

  Future<Either<Failure, Success>> call(String id) {
    return repository.deletePromet(id);
  }
}
