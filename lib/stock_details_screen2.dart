import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:myapp/api/gemini_stock_api.dart';
import 'package:url_launcher/url_launcher.dart';

class StockDetailsScreen2 extends StatefulWidget {
  String search;

  StockDetailsScreen2({
    required this.search,
  });

  @override
  State<StockDetailsScreen2> createState() =>
      _StockDetailsScreen2State();
}

class _StockDetailsScreen2State extends State<StockDetailsScreen2> {
  String finnhubApiKey = "d9s41a9r01qoo7o6mmngd9s41a9r01qoo7o6mmo0";

  bool isLoading = true;
  String errorMessage = "";

  String symbol = "";
  String companyName = "";

  double currentPrice = 0;
  double openPrice = 0;
  double highPrice = 0;
  double lowPrice = 0;
  double previousClose = 0;
  double change = 0;
  double changePercent = 0;

  String outlook = "";
  String riskLevel = "";
  String analysis = "";

  List<String> strengths = [];
  List<String> risks = [];

  @override
  void initState() {
    super.initState();
    loadStock();
  }


  void shareToWhatsApp() async {
    String message = """
StockInvest Stock Analysis

$companyName ($symbol)

Current Price: \$${currentPrice.toStringAsFixed(2)}
Change: ${change >= 0 ? "+" : ""}${change.toStringAsFixed(2)}
Change %: ${changePercent.toStringAsFixed(2)}%

Open: \$${openPrice.toStringAsFixed(2)}
High: \$${highPrice.toStringAsFixed(2)}
Low: \$${lowPrice.toStringAsFixed(2)}
Previous Close: \$${previousClose.toStringAsFixed(2)}

AI Analysis

Outlook: $outlook
Risk Level: $riskLevel

$analysis

Generated using StockInvest
For educational purposes only.
""";

    Uri whatsappUrl = Uri.parse(
      "https://wa.me/?text=${Uri.encodeComponent(message)}",
    );

    try {
      await launchUrl(
        whatsappUrl,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Could not open WhatsApp",
          ),
        ),
      );
    }
  }

  void loadStock() async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = "";
      });

      // STEP 1:
      // Gemini detects the company and stock symbol
      GeminiStockApi gemini = GeminiStockApi();

      Map<String, dynamic> aiData =
      await gemini.analyzeStock(widget.search);

      symbol = aiData["symbol"] ?? "";
      companyName = aiData["company_name"] ?? "";

      outlook = aiData["outlook"] ?? "";
      riskLevel = aiData["risk_level"] ?? "";
      analysis = aiData["analysis"] ?? "";

      strengths =
      List<String>.from(aiData["strengths"] ?? []);

      risks =
      List<String>.from(aiData["risks"] ?? []);

      if (symbol.isEmpty) {
        throw Exception("Stock symbol not found");
      }

      // STEP 2:
      // Get current stock information from Finnhub
      String url =
          "https://finnhub.io/api/v1/quote?symbol=$symbol&token=$finnhubApiKey";

      var response =
      await http.get(Uri.parse(url));

      if (response.statusCode != 200) {
        throw Exception("Could not get stock price");
      }

      Map<String, dynamic> stockData =
      jsonDecode(response.body);

      currentPrice =
          (stockData["c"] ?? 0).toDouble();

      openPrice =
          (stockData["o"] ?? 0).toDouble();

      highPrice =
          (stockData["h"] ?? 0).toDouble();

      lowPrice =
          (stockData["l"] ?? 0).toDouble();

      previousClose =
          (stockData["pc"] ?? 0).toDouble();

      change =
          (stockData["d"] ?? 0).toDouble();

      changePercent =
          (stockData["dp"] ?? 0).toDouble();

      setState(() {
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage =
        "Could not load stock information";
      });

      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          shareToWhatsApp();
        },
        backgroundColor: Color(0xFF25D366),
        child: Icon(
          Icons.chat_bubble,
          color: Colors.white,
          size: 27,
        ),
      ),

      appBar: AppBar(
        backgroundColor: Color(0xFF081F4D),
        foregroundColor: Colors.white,
        title: Text(
          symbol.isEmpty ? widget.search : symbol,
        ),
        actions: [
          IconButton(
            onPressed: loadStock,
            icon: Icon(Icons.refresh),
          ),
        ],
      ),

      body: isLoading
          ? Center(
        child: CircularProgressIndicator(),
      )
          : errorMessage.isNotEmpty
          ? Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 50,
              color: Colors.grey,
            ),
            SizedBox(height: 15),
            Text(errorMessage),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: loadStock,
              child: Text("TRY AGAIN"),
            ),
          ],
        ),
      )
          : SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Color(0xFF081F4D),
                borderRadius:
                BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Text(
                    symbol,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    companyName,
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 25),
                  Text(
                    "\$${currentPrice.toStringAsFixed(2)}",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "${change >= 0 ? "+" : ""}${change.toStringAsFixed(2)}  (${changePercent.toStringAsFixed(2)}%)",
                    style: TextStyle(
                      color: change >= 0
                          ? Colors.greenAccent
                          : Colors.redAccent,
                      fontSize: 16,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            Text(
              "Market Information",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),

            SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color:
                    Colors.grey.shade200,
                    blurRadius: 6,
                  ),
                ],
              ),
              child: Column(
                children: [
                  detailRow(
                    "Current Price",
                    currentPrice,
                  ),
                  Divider(),
                  detailRow(
                    "Open",
                    openPrice,
                  ),
                  Divider(),
                  detailRow(
                    "Day High",
                    highPrice,
                  ),
                  Divider(),
                  detailRow(
                    "Day Low",
                    lowPrice,
                  ),
                  Divider(),
                  detailRow(
                    "Previous Close",
                    previousClose,
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            Text(
              "AI Analysis",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),

            SizedBox(height: 15),

            Row(
              children: [
                Expanded(
                  child: analysisBox(
                    "Outlook",
                    outlook,
                    Icons.trending_up,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: analysisBox(
                    "Risk",
                    riskLevel,
                    Icons.speed,
                  ),
                ),
              ],
            ),

            SizedBox(height: 15),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFFE6F7ED),
                borderRadius:
                BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        color:
                        Color(0xFF081F4D),
                      ),
                      SizedBox(width: 10),
                      Text(
                        "Gemini Analysis",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                          color:
                          Color(0xFF081F4D),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Text(
                    analysis,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.5,
                      color:
                      Color(0xFF081F4D),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 25),

            Text(
              "Strengths",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),

            SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: strengths
                    .map(
                      (item) => Padding(
                    padding:
                    EdgeInsets.only(
                        bottom: 8),
                    child: Text(
                      "• $item",
                    ),
                  ),
                )
                    .toList(),
              ),
            ),

            SizedBox(height: 25),

            Text(
              "Risks",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),

            SizedBox(height: 10),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: risks
                    .map(
                      (item) => Padding(
                    padding:
                    EdgeInsets.only(
                        bottom: 8),
                    child: Text(
                      "• $item",
                    ),
                  ),
                )
                    .toList(),
              ),
            ),

            SizedBox(height: 25),

            Container(
              width: double.infinity,
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(12),
              ),
              child: Text(
                "AI-generated analysis is for educational purposes only and is not financial advice.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget detailRow(
      String title,
      double value,
      ) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Row(
        mainAxisAlignment:
        MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.grey.shade700,
            ),
          ),
          Text(
            "\$${value.toStringAsFixed(2)}",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF081F4D),
            ),
          ),
        ],
      ),
    );
  }

  Widget analysisBox(
      String title,
      String value,
      IconData icon,
      ) {
    return Container(
      padding: EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: Color(0xFF081F4D),
          ),
          SizedBox(height: 8),
          Text(
            title,
            style: TextStyle(
              color: Colors.grey,
            ),
          ),
          SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF081F4D),
            ),
          ),
        ],
      ),
    );
  }
}