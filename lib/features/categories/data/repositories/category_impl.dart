// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:advanced_gpt/core/util/helper/id.dart';
import 'package:dartz/dartz.dart';

import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/core/result/success.dart';
import 'package:advanced_gpt/features/categories/data/datasources/local_data_source.dart';
import 'package:advanced_gpt/features/categories/domain/entities/category.dart';
import 'package:advanced_gpt/features/categories/domain/repositories/category.dart';

// The implementation of our categories repository in domain layer
class CategoriesRepositoryImpl implements CategoriesRepository {
  final CategoriesLocalDataSource dataSource;
  CategoriesRepositoryImpl({
    required this.dataSource,
  });
  @override
  Future<Either<Failure, Id>> createCategory(String name) async {
    try {
      final id = await dataSource.createCategory(name);
      return Right(id);
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Success>> deleteCategory(String id) async {
    try {
      await dataSource.deleteCategory(id);
      return Right(Success());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Category>> getCategory(String id) async {
    try {
      final result = await dataSource.getCategory(id);
      return Right(result.toEntityCategory());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Categories>> listCategories() async {
    try {
      final result = await dataSource.listCategories();
      return Right(result.toEntityCategories());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Success>> updateCategory(
      String name, String id) async {
    try {
      await dataSource.updateCategory(name, id);
      return Right(Success());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }
}
