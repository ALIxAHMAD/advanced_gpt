import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/result/success.dart';
import '../repositories/promets.dart';

// update promet use case to use in our presentation
class UpdatePrometUseCase {
  final PrometsRepository repository;

  UpdatePrometUseCase(this.repository);

  Future<Either<Failure, Success>> call(
    String id,
    String system,
    String user,
    String assistant,
  ) {
    return repository.updatePromet(id, system, user, assistant);
  }
}
