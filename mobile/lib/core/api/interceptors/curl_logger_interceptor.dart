import 'dart:convert';
import 'package:dio/dio.dart';

/// Interceptor dùng để log request ra dạng cURL chuẩn
class CurlLoggerInterceptor extends Interceptor {
  final bool printResponse;
  final void Function(String)? onLog;

  CurlLoggerInterceptor({this.printResponse = false, this.onLog});

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final buffer = StringBuffer();

    buffer.write('curl -X ${options.method} "${options.uri}"');

    // Headers
    options.headers.forEach((k, v) {
      buffer.write(' \\\n  -H "${_escape(k)}: ${_escape(v.toString())}"');
    });

    // Cookies
    if (options.extra['cookies'] != null) {
      final cookies = options.extra['cookies'];
      buffer.write(' \\\n  -b "${_escape(cookies.toString())}"');
    }

    // Body
    if (options.data != null) {
      if (options.data is Map || options.data is List) {
        final data = jsonEncode(options.data);
        buffer.write(' \\\n  -d \'${_escape(data)}\'');
      } else {
        buffer.write(' \\\n  -d \'${_escape(options.data.toString())}\'');
      }
    }

    final curlCommand = buffer.toString();
    if (onLog != null) {
      onLog!(curlCommand);
    } else {
      print('\n================= 🌐 CURL REQUEST =================');
      print(curlCommand);
      print('===================================================\n');
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (printResponse) {
      print('------ Response (${response.statusCode}) ------');
      print(response.data);
      print('-----------------------------------------------');
    }
    handler.next(response);
  }

  String _escape(String value) {
    return value.replaceAll('"', '\\"').replaceAll("'", "\\'");
  }
}
