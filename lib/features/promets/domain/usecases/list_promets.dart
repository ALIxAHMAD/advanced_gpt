import 'package:dartz/dartz.dart';

import '../../../../core/result/failure.dart';
import '../entities/promet.dart';
import '../repositories/promets.dart';

// list promets use case to use in our presentation
class ListPrometsUseCase {
  final PrometsRepository repository;

  ListPrometsUseCase(this.repository);

  Future<Either<Failure, Promets>> call() {
    return repository.listPromets();
  }
}
