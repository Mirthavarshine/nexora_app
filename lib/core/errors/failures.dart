// lib/core/errors/failures.dart
//returned by repositories up to the Blocs. Clean, user-facing error types the UI can act on.
import 'package:equatable/equatable.dart';

// Base class — every failure in the app extends this
abstract class Failure extends Equatable {
  final String message;
  const Failure(this.message);

  @override
  List<Object> get props => [message];
}

// Network/API failed
class ServerFailure extends Failure {
  const ServerFailure(super.message);
}

// Local storage failed
class CacheFailure extends Failure {
  const CacheFailure(super.message);
}

// No internet
class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

// Token expired, wrong credentials
class AuthFailure extends Failure {
  const AuthFailure(super.message);
}

// Input didn't pass validation
class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}