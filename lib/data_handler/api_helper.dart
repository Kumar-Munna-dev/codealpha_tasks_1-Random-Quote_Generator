import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiHelper {
  final http.Client client;
  ApiHelper({http.Client? client}) : client = client ?? http.Client();

  Future<List<Quotes>> featchResponse() async {
    http.Response response = await client.get(
      Uri.https('motivational-spark-api.vercel.app', '/api/quotes/random/300'),
    );

    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);

      List<Quotes> quotes = body.map((item) => Quotes.fromJson(item)).toList();

      return quotes;
    } else {
      throw Exception('Failed To Load Quotes');
    }
  }
}

class Quotes {
  final String quote;
  final String author;
  final int? id;

  Quotes({this.id, required this.quote, required this.author});

  factory Quotes.fromJson(Map<String, dynamic> json) {
    return Quotes(
      id: json['id'],
      quote: json['quote'] ?? '',
      author: json['author'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {'quote': quote, 'author': author};
  }
}
