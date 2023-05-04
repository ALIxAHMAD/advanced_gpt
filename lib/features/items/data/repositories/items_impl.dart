// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:advanced_gpt/core/util/helper/id.dart';
import 'package:dartz/dartz.dart';

import 'package:advanced_gpt/features/items/data/datasources/local_datasource/data_source.dart';
import 'package:advanced_gpt/features/items/data/datasources/remote_datasource/data_source.dart';

import '../../../../core/result/failure.dart';
import '../../../../core/result/success.dart';
import '../../../../core/util/helper/connectivity.dart';
import '../../domain/entities/item.dart';
import '../../domain/repositories/items.dart';

class ItemsRepositoryImpl implements ItemsRepository {
  final ItemsLocalDataSource localDataSource;
  final ItemsRemoteDataSource remoteDataSource;
  ItemsRepositoryImpl({
    required this.localDataSource,
    required this.remoteDataSource,
  });

  @override
  Future<Either<Failure, Id>> createItem(
    String title,
    String body,
    String categoryId,
  ) async {
    try {
      final result = await localDataSource.createItem(title, body, categoryId);
      return Right(result);
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Success>> deleteItem(String id) async {
    try {
      await localDataSource.deleteItem(id);
      return Right(Success());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Item>> getItem(String id) async {
    try {
      final result = await localDataSource.getItem(id);
      return Right(result.toEntityItem());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, ItemBodyCompletion>> itemBodyCompletion(
    String system,
    String user,
    String assistant,
  ) async {
    try {
      final result = await remoteDataSource.itemBodyCompletion(
        system,
        user,
        assistant,
      );
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Items>> listItemsByCategoryId(
      String categoryId) async {
    try {
      final result = await localDataSource.listItemsByCategoryId(categoryId);
      return Right(result.toEntityItems());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Success>> deleteItems(String categoryId) async {
    try {
      await localDataSource.deleteItems(categoryId);
      return Right(Success());
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, Stream<ItemBodyCompletion>>> itemBodyCompletionStream(
    String system,
    String user,
    String assistant,
  ) async {
    final isConnectedToInternet = await isConnected();
    if (!isConnectedToInternet) {
      return const Left(ServerFailure("No internet connection"));
    }
    try {
      final result = await remoteDataSource.itemBodyCompletionStream(
        system,
        user,
        assistant,
      );
      return Right(result);
    } catch (e) {
      return Left(LocalDataSourceFailure(e.toString()));
    }
  }
}
