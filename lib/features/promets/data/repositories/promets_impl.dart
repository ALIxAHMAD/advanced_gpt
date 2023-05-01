// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/core/result/success.dart';
import 'package:advanced_gpt/core/util/helper/id.dart';
import 'package:advanced_gpt/features/promets/data/datasources/local_data_source.dart';
import 'package:advanced_gpt/features/promets/domain/entities/promet.dart';

import '../../domain/repositories/promets.dart';

class PrometsRepositoryImpl implements PrometsRepository {
  final PrometsLocalDataSource dataSource;
  PrometsRepositoryImpl({
    required this.dataSource,
  });
  @override
  Future<Either<Failure, Id>> createPromet(
    String system,
    String user,
    String assistant,
  ) async {
    try {
      final result = await dataSource.createPromet(system, user, assistant);
      return Right(result);
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Success>> deletePromet(String id) async {
    try {
      await dataSource.deletePromet(id);
      return Right(Success());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Promet>> getPromet(String id) async {
    try {
      final result = await dataSource.getPromet(id);
      return Right(result.toEntityPromet());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Promets>> listPromets() async {
    try {
      final result = await dataSource.listPromets();
      return Right(result.toEntityPromets());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Success>> updatePromet(
    String id,
    String system,
    String user,
    String assistant,
  ) async {
    try {
      await dataSource.updatePromet(id, system, user, assistant);
      return Right(Success());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }
}
