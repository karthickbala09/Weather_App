abstract class Failure {
  final String message;
  const Failure(this.message);
}

class NetworkFailure extends Failure {
  const NetworkFailure() : super("No Internet Connection");
}

class CityNotFoundFailure extends Failure {
  const CityNotFoundFailure() : super("City not found");
}

class ServerFailure extends Failure {
  const ServerFailure() : super("Server error. Try again");
}

class UnknownFailure extends Failure {
  const UnknownFailure() : super("Something went wrong");
}
