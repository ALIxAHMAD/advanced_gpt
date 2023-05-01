import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/features/promets/domain/entities/promet.dart';
import 'package:advanced_gpt/features/promets/domain/repositories/promets.dart';
import 'package:dartz/dartz.dart';

// list promets use case to use in our presentation
class ListPrometsUseCase {
  final PrometsRepository repository;

  ListPrometsUseCase(this.repository);

  Future<Either<Failure, Promets>> call() {
    return repository.listPromets();
  }
}
