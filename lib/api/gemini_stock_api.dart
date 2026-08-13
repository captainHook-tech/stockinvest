import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiStockApi {
  String apiKey = "AQ.Ab8RN6LpIPXFPfjN9BNg6kbeO5J81pV6QlD6PW1olO-AcY1Dzw";

  Future<Map<String, dynamic>> analyzeStock(String search) async {

    String url =
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-3.5-flash:generateContent?key=$apiKey";

    String prompt = """
The user entered this stock or company:

$search

You are a stock analysis assistant.

First identify the correct publicly traded company and its stock symbol.

For example:
Google = GOOGL
Apple = AAPL
Microsoft = MSFT
Tesla = TSLA

Return an educational analysis of the company.

IMPORTANT:
Return only information in the required JSON format.
Do not guarantee investment returns.
Do not give guaranteed financial advice.

The outlook must only be:
Positive
Neutral
Negative

The risk level must only be:
Low
Medium
High
""";

    var response = await http.post(
      Uri.parse(url),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({
        "contents": [
          {
            "parts": [
              {
                "text": prompt,
              }
            ]
          }
        ],

        "generationConfig": {
          "responseMimeType": "application/json",

          "responseJsonSchema": {
            "type": "object",

            "properties": {

              "symbol": {
                "type": "string"
              },

              "company_name": {
                "type": "string"
              },

              "outlook": {
                "type": "string",
                "enum": [
                  "Positive",
                  "Neutral",
                  "Negative"
                ]
              },

              "risk_level": {
                "type": "string",
                "enum": [
                  "Low",
                  "Medium",
                  "High"
                ]
              },

              "analysis": {
                "type": "string"
              },

              "strengths": {
                "type": "array",
                "items": {
                  "type": "string"
                }
              },

              "risks": {
                "type": "array",
                "items": {
                  "type": "string"
                }
              }
            },

            "required": [
              "symbol",
              "company_name",
              "outlook",
              "risk_level",
              "analysis",
              "strengths",
              "risks"
            ],

            "additionalProperties": false
          }
        }
      }),
    );

    if (response.statusCode == 200) {

      Map<String, dynamic> responseData =
      jsonDecode(response.body);

      String result =
      responseData["candidates"][0]
      ["content"]["parts"][0]["text"];

      Map<String, dynamic> stockData =
      jsonDecode(result);

      return stockData;

    } else {

      print(response.body);

      throw Exception(
        "Gemini API error: ${response.statusCode}",
      );
    }
  }
}