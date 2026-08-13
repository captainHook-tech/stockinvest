import 'dart:convert';
import 'package:http/http.dart' as http;

class StockApi {
  String apiKey = "d9s41a9r01qoo7o6mmngd9s41a9r01qoo7o6mmo0";

  Future<double> getCurrentPrice(String symbol) async {
    String url =
        "https://finnhub.io/api/v1/quote?symbol=$symbol&token=$apiKey";

    var response = await http.get(
      Uri.parse(url),
    );

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);

      double currentPrice =
      (data["c"] as num).toDouble();

      return currentPrice;
    }
    return 0;
  }
}