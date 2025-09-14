import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../entities/promet.dart';
import '../repositories/promets.dart';

// get promet use case to use in our presentation
class GetPrometUseCase {
  final PrometsRepository repository;

  GetPrometUseCase(this.repository);

  Future<Either<Failure, Promet>> call(String id) {
    return repository.getPromet(id);
  }
}
