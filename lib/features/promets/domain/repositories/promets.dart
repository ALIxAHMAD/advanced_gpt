import 'package:advanced_gpt/core/result/failure.dart';
import 'package:advanced_gpt/core/result/success.dart';
import 'package:advanced_gpt/features/promets/domain/entities/promet.dart';
import 'package:dartz/dartz.dart';

import '../../../../core/util/helper/id.dart';

abstract class PrometsRepository {
  // list all promets
  Future<Either<Failure, Promets>> listPromets();
  // get a specific promet by its id
  Future<Either<Failure, Promet>> getPromet(String id);
  // create a new promet and return its id
  Future<Either<Failure, Id>> createPromet(
    String system,
    String user,
    String assistant,
  );
  // update the promet by its id
  Future<Either<Failure, Success>> updatePromet(
    String id,
    String system,
    String user,
    String assistant,
  );
  // delete the promet by its id
  Future<Either<Failure, Success>> deletePromet(String id);
}
