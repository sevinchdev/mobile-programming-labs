import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

Map<String, dynamic> fixtureJson() =>
    jsonDecode(File('test/fixtures/product.json').readAsStringSync())
        as Map<String, dynamic>;

Map<String, dynamic> pageJson() => {
      'products': [fixtureJson()],
      'total': 1,
      'skip': 0,
      'limit': 20,
    };

http.Response jsonResponse(Object body, [int status = 200]) =>
    http.Response(
      jsonEncode(body),
      status,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );