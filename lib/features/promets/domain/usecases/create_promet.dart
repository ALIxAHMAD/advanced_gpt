import 'package:advanced_gpt/features/promets/domain/repositories/promets.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/util/helper/id.dart';

// create promet use case to use in our presentation
class CreatePrometUseCase {
  final PrometsRepository repository;

  CreatePrometUseCase(this.repository);

  Future<Either<Failure, Id>> call(
    String system,
    String user,
    String assistant,
  ) {
    return repository.createPromet(system, user, assistant);
  }
}
