/// Why an action failed. The presentation layer picks the text to show.
sealed class Failure {
  const Failure();
}

/// The server could not be reached or refused the request.
final class ServerFailure extends Failure {
  const ServerFailure();
}

/// Too many complaints came from this internet connection.
final class TooManyComplaintsFailure extends Failure {
  const TooManyComplaintsFailure();
}
