import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:todo/app/error/failures.dart';

abstract interface class IUseCase<ReturnType, Params> {
  const IUseCase();

  FutureOr<Either<Failure, ReturnType>> call(Params params);
}

class NoParams {
  const NoParams();
}
