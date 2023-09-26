import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:routines_app/app/domain/entities/response.dart';
import 'package:routines_app/app/services/http/i_http_service.dart';

import '../../configuration/app_config.dart';
import '../../domain/string.dart';
import 'http_error.dart';

class HttpService extends IHttpService {
  static final HttpService _instance = HttpService._();

  static HttpService get instance => _instance;

  HttpService._() : super(AppConfig.instance.values.apiUrl);

  @override
  Future<Response> delete(String path,
      {String? data, Map<String, dynamic>? headers}) {
    // TODO: implement delete
    throw UnimplementedError();
  }

  @override
  Future<Response> get(String url, {Map<String, dynamic>? params}) {
    // TODO: implement get
    throw UnimplementedError();
  }

  @override
  Future<Response> post(String path,
      {String? data, Map<String, dynamic>? headers}) async {
    try {
      final uri = Uri.parse('$baseUrl$path');
      final response = await http.post(uri, body: data, headers: {
        "Content-Type": "application/json",
      });
      if (response.statusCode == 500) {
        throw const HttpError('Erro interno no servidor', statusCode: 500);
      }
      if (response.statusCode != 200) {
        throw HttpError(response.body, statusCode: response.statusCode);
      }
      try {
        return Response(
          jsonDecode(response.body),
          statusCode: response.statusCode,
        );
      } catch (error) {
        throw HttpError(error.toString(), statusCode: response.statusCode);
      }
    } catch (error) {
      throw HttpError(error.toString());
    }
  }

  @override
  Future<Response> put(String path,
      {String? data, Map<String, dynamic>? headers}) {
    // TODO: implement put
    throw UnimplementedError();
  }

  @override
  Future<Response> postWithParams(String path,
      {required Map<String, dynamic> params,
      String? data,
      Map<String, dynamic>? headers}) async {
    try {
      final uri = StringUtils.makeURI(baseUrl, path, params: params);
      final response = await http.post(Uri.parse(uri), body: data, headers: {
        "Content-Type": "application/json",
      });
      if (response.statusCode == 500) {
        throw const HttpError('Erro interno no servidor', statusCode: 500);
      }
      if (response.statusCode != 200) {
        throw HttpError(response.body, statusCode: response.statusCode);
      }
      try {
        return Response(
          jsonDecode(response.body),
          statusCode: response.statusCode,
        );
      } catch (error) {
        throw HttpError(error.toString(), statusCode: response.statusCode);
      }
    } catch (error) {
      throw HttpError(error.toString());
    }
  }
}
