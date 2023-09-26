import 'dart:typed_data';

class Response {
  final dynamic data;
  final int? statusCode;
  final Uint8List? dataBytes;
  const Response(
    this.data, {
    required this.statusCode,
    this.dataBytes,
  });
}
