import 'package:flutter/material.dart';
import 'package:myapp/api/openai_stock_api.dart';
import 'package:shared_preferences/shared_preferences.dart';

class StockDetailsScreen extends StatefulWidget {
  String symbol;

  StockDetailsScreen({required this.symbol});

  @override
  State<StockDetailsScreen> createState() => _StockDetailsScreenState();
}

class _StockDetailsScreenState extends State<StockDetailsScreen> {
  double currentPrice = 0;
  double openPrice = 0;
  double highPrice = 0;
  double lowPrice = 0;
  double previousClose = 0;

  bool isLoading = false;

  Map<String, dynamic>? stockData ;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    searchStock();
  }
  void searchStock() async {
    String search = widget.symbol;

    if (search.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Please enter a stock or company name",
          ),
        ),
      );

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      OpenAIStockApi api = OpenAIStockApi();

      Map<String, dynamic> analysis =
      await api.analyzeStock(search);
      
      print("API ${analysis}");

      //String symbol = analysis["symbol"];

      // SharedPreferences prefs = await SharedPreferences.getInstance();
      //
      // searchHistory.remove(symbol);
      // searchHistory.insert(0, symbol);

      // await prefs.setStringList(
      //   "searchHistory",
      //   searchHistory,
      // );

      setState(() {
        isLoading = false;
        stockData = analysis;
      });

      // Navigator.push(
      //   context,
      //   MaterialPageRoute(
      //     builder: (context) =>
      //         StockDetailsScreen(
      //           stockData: analysis,
      //         ),
      //   ),
      // );
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            "Could not analyze stock",
          ),
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),

      appBar: AppBar(
        backgroundColor: Color(0xFF081F4D),
        foregroundColor: Colors.white,

        title: Text(
          widget.symbol,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        centerTitle: true,
      ),

      body:  isLoading ? CircularProgressIndicator() : SingleChildScrollView(
        padding: EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              stockData!["company_name"],
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "\$${stockData!["current_price"]}",
              style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),
            SizedBox(height: 5),
            Text(
              "${stockData!["price_change_percent"]}%",
            ),
            SizedBox(height: 30),

            Text(
              "Market Summary",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),
            Text(
              stockData!["market_summary"],
            ),

            SizedBox(height: 30),

            Text(
              "AI Analysis",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 10),

            Text(
              "Outlook: ${stockData!["outlook"]}",
            ),

            Text(
              "Risk: ${stockData!["risk_level"]}",
            ),

            SizedBox(height: 15),

            Text(
              stockData!["analysis"],
            ),

            SizedBox(height: 25),

            Text(
              "Strengths",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            ...List<String>.from(
              stockData!["strengths"],
            ).map(
                  (item) => Text("• $item"),
            ),

            SizedBox(height: 25),

            Text(
              "Risks",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            ...List<String>.from(
              stockData!["risks"],
            ).map(
                  (item) => Text("• $item"),
            ),
          ],
        ),
      ),

      // body: SingleChildScrollView(
      //   padding: EdgeInsets.all(25),
      //
      //   child: Column(
      //     crossAxisAlignment: CrossAxisAlignment.start,
      //
      //     children: [
      //       Container(
      //         width: double.infinity,
      //
      //         padding: EdgeInsets.all(25),
      //
      //         decoration: BoxDecoration(
      //           color: Color(0xFF081F4D),
      //
      //           borderRadius: BorderRadius.circular(20),
      //         ),
      //
      //         child: Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //
      //           children: [
      //             Text(
      //               widget.symbol,
      //
      //               style: TextStyle(
      //                 color: Colors.white,
      //
      //                 fontSize: 30,
      //
      //                 fontWeight: FontWeight.bold,
      //               ),
      //             ),
      //
      //             SizedBox(height: 8),
      //
      //             Text(
      //               "Stock Information",
      //
      //               style: TextStyle(color: Colors.white70, fontSize: 15),
      //             ),
      //
      //             SizedBox(height: 20),
      //
      //             Text(
      //               "\$${currentPrice.toStringAsFixed(2)}",
      //
      //               style: TextStyle(
      //                 color: Colors.white,
      //
      //                 fontSize: 35,
      //
      //                 fontWeight: FontWeight.bold,
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //
      //       SizedBox(height: 30),
      //
      //       Text(
      //         "Market Details",
      //
      //         style: TextStyle(
      //           fontSize: 21,
      //
      //           fontWeight: FontWeight.bold,
      //
      //           color: Color(0xFF081F4D),
      //         ),
      //       ),
      //
      //       SizedBox(height: 15),
      //
      //       Container(
      //         width: double.infinity,
      //
      //         padding: EdgeInsets.all(20),
      //
      //         decoration: BoxDecoration(
      //           color: Colors.white,
      //
      //           borderRadius: BorderRadius.circular(18),
      //
      //           boxShadow: [
      //             BoxShadow(color: Colors.grey.shade200, blurRadius: 5),
      //           ],
      //         ),
      //
      //         child: Column(
      //           children: [
      //             detailRow("Current Price", currentPrice),
      //
      //             Divider(),
      //
      //             detailRow("Open", openPrice),
      //
      //             Divider(),
      //
      //             detailRow("Day High", highPrice),
      //
      //             Divider(),
      //
      //             detailRow("Day Low", lowPrice),
      //
      //             Divider(),
      //
      //             detailRow("Previous Close", previousClose),
      //           ],
      //         ),
      //       ),
      //
      //       SizedBox(height: 30),
      //
      //       Text(
      //         "AI Analysis",
      //
      //         style: TextStyle(
      //           fontSize: 21,
      //
      //           fontWeight: FontWeight.bold,
      //
      //           color: Color(0xFF081F4D),
      //         ),
      //       ),
      //
      //       SizedBox(height: 15),
      //
      //       Container(
      //         width: double.infinity,
      //
      //         padding: EdgeInsets.all(20),
      //
      //         decoration: BoxDecoration(
      //           color: Color(0xFFE6F7ED),
      //
      //           borderRadius: BorderRadius.circular(18),
      //         ),
      //
      //         child: Column(
      //           crossAxisAlignment: CrossAxisAlignment.start,
      //
      //           children: [
      //             Row(
      //               children: [
      //                 Icon(Icons.auto_awesome, color: Color(0xFF081F4D)),
      //
      //                 SizedBox(width: 10),
      //
      //                 Text(
      //                   "AI Advisor",
      //
      //                   style: TextStyle(
      //                     fontSize: 18,
      //
      //                     fontWeight: FontWeight.bold,
      //
      //                     color: Color(0xFF081F4D),
      //                   ),
      //                 ),
      //               ],
      //             ),
      //
      //             SizedBox(height: 15),
      //
      //             Text(
      //               "AI analysis for ${widget.symbol} will appear here.",
      //
      //               style: TextStyle(
      //                 fontSize: 15,
      //
      //                 color: Color(0xFF081F4D),
      //
      //                 height: 1.5,
      //               ),
      //             ),
      //           ],
      //         ),
      //       ),
      //
      //       SizedBox(height: 30),
      //
      //       Container(
      //         width: double.infinity,
      //
      //         padding: EdgeInsets.all(15),
      //
      //         decoration: BoxDecoration(
      //           color: Colors.white,
      //
      //           borderRadius: BorderRadius.circular(12),
      //         ),
      //
      //         child: Text(
      //           "For educational purposes only. This is not financial advice.",
      //
      //           textAlign: TextAlign.center,
      //
      //           style: TextStyle(color: Colors.grey, fontSize: 12),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }

  Widget detailRow(String title, double value) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(title, style: TextStyle(color: Colors.grey.shade700)),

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
}
