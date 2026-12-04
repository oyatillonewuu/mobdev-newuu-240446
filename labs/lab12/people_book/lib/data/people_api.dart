import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/people_page.dart';

class ApiException implements Exception {
  const ApiException(this.message);
  final String message;
  @override
  String toString() => message;
}

class PeopleApi {
  PeopleApi({http.Client? client, Duration? timeout})
    : _client = client ?? http.Client(),
      _timeout = timeout ?? Duration(seconds: 10);
  final http.Client _client;
  final Duration _timeout;

  static const _host = 'randomuser.me';
  static const _fields = 'name,location,email,login,dob,phone,id,picture,nat';
  Future<PeoplePage> getPeople({
    required String seed,
    int page = 1,
    int results = 20,
    List<String> nats = const [],
  }) async {
    final uri = Uri.https(_host, '/api/1.4/', {
      'seed': seed, 'page': '$page', 'results': '$results',
      'inc': _fields,
      if (nats.isNotEmpty) 'nat': nats.join(','),
      // 4.
      // 5.
    });
    return PeoplePage.fromJson(await _get(uri));
  }

  Future<Map<String, dynamic>> _get(Uri uri) async {
    final http.Response response;

    try {
      response = await _client.get(uri).timeout(_timeout);
    } on TimeoutException {
      throw ApiException("Server couldn't answer within expected time window.");
    } on http.ClientException {
      throw ApiException(
        "Something went wrong in asking the server for response. Please, check your internet connection or try again later.",
      );
    }

    if (response.statusCode != 200) {
      throw ApiException('Server answered ${response.statusCode}');
    }

    final Map<String, dynamic> json;

    try {
      json = jsonDecode(response.body) as Map<String, dynamic>;
      if (json['error'] case final String message) {
        // 6.
        throw ApiException(message);
      }
    } on FormatException {
      throw ApiException(
        "Server answered with invalid response. Please, try again later.",
      );
    }

    return json;
  }
}
