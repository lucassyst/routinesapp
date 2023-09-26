class ReturnData<T> {
  final String? message;
  final int? statusCode;
  final bool hasError;
  final T? data;

  ReturnData({
    this.message,
    this.statusCode,
    this.data,
  }) : hasError = data == null;
}
