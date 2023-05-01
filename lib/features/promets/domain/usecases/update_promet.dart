import 'package:advanced_gpt/core/result/success.dart';
import 'package:advanced_gpt/features/promets/domain/repositories/promets.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';

// update promet use case to use in our presentation
class UpdatePrometUseCase {
  final PrometsRepository repository;

  UpdatePrometUseCase(this.repository);

  Future<Either<Failure, Success>> updatePromet(
    String id,
    String system,
    String user,
    String assistant,
  ) {
    return repository.updatePromet(id, system, user, assistant);
  }
}
