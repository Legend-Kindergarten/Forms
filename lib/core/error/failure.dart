/// Why an action failed. The presentation layer picks the text to show.
sealed class Failure {
  const Failure();
}

/// The server could not be reached or refused the request.
final class ServerFailure extends Failure {
  const ServerFailure();
}
