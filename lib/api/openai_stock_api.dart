import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenAIStockApi {
  String apiKey = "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";

  Future<Map<String, dynamic>> analyzeStock(String search) async {
    String url = "https://api.openai.com/v1/responses";

    var response = await http.post(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $apiKey",
      },
      body: jsonEncode({
        "model": "gpt-5.6",
        "tools": [
          {
            "type": "web_search"
          }
        ],
        "input": [
          {
            "role": "developer",
            "content":
            "You are a stock research assistant. The user may enter a company name such as Google or a stock symbol such as GOOGL. Identify the correct publicly traded company and ticker. Use web search to obtain current public information. Give concise educational analysis only. Do not guarantee returns."
          },
          {
            "role": "user",
            "content": "Analyze this stock or company: $search"
          }
        ],
        "text": {
          "format": {
            "type": "json_schema",
            "name": "stock_analysis",
            "strict": true,
            "schema": {
              "type": "object",
              "properties": {
                "symbol": {
                  "type": "string"
                },
                "company_name": {
                  "type": "string"
                },
                "current_price": {
                  "type": "number"
                },
                "price_change_percent": {
                  "type": "number"
                },
                "market_summary": {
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
                "current_price",
                "price_change_percent",
                "market_summary",
                "outlook",
                "risk_level",
                "analysis",
                "strengths",
                "risks"
              ],
              "additionalProperties": false
            }
          }
        }
      }),
    );

    if (response.statusCode == 200) {
      Map<String, dynamic> responseData =
      jsonDecode(response.body);
      print("Response ${response.body}");
      String outputText = "";

      List output = responseData["output"];

      for (var item in output) {
        if (item["type"] == "message") {
          List content = item["content"];

          for (var part in content) {
            if (part["type"] == "output_text") {
              outputText = part["text"];
            }
          }
        }
      }

      return jsonDecode(outputText);
    } else {
      print(response.body);
      throw Exception(
        "OpenAI API error: ${response.statusCode}",
      );
    }
  }
}