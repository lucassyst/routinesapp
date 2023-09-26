import '../../domain/entities/response.dart';

abstract class IHttpService {
  String _baseUrl;

  IHttpService(this._baseUrl);

  String get baseUrl => _baseUrl;

  Future<Response> get(String url, {Map<String, dynamic>? params});

  Future<Response> post(
    String path, {
    String? data,
    Map<String, dynamic>? headers,
  });

  Future<Response> put(
    String path, {
    String? data,
    Map<String, dynamic>? headers,
  });

  Future<Response> delete(
    String path, {
    String? data,
    Map<String, dynamic>? headers,
  });

  Future<Response> postWithParams(
    String path, {
    required Map<String, dynamic> params,
    String? data,
    Map<String, dynamic>? headers,
  });
}
