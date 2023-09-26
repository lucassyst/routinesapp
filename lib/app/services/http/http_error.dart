abstract class IHttpError {
  abstract final String message;
  abstract final int? statusCode;
}

class HttpError implements IHttpError {
  @override
  final String message;

  @override
  final int? statusCode;

  const HttpError(this.message, {this.statusCode});
}
