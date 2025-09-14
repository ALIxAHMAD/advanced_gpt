import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/result/success.dart';
import '../repositories/promets.dart';

// delete promet use case to use in our presentation
class DeletePrometUseCase {
  final PrometsRepository repository;

  DeletePrometUseCase(this.repository);

  Future<Either<Failure, Success>> call(String id) {
    return repository.deletePromet(id);
  }
}
