class StringUtils {
  static String makeURI(String baseUrl, String path,
      {Map<String, dynamic>? params}) {
    String url = '$baseUrl$path';
    if (params != null && params.isNotEmpty) {
      url += "?";
      List<String> queryParameters = [];

      params.forEach((key, value) {
        queryParameters.add("$key=${Uri.encodeComponent(value.toString())}");
      });

      url += queryParameters.join("&");
    }

    return url;
  }
}
