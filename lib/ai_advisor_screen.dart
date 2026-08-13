import 'package:flutter/material.dart';
import 'package:myapp/stock_details_screen2.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'stock_details_screen.dart';

class AIAdvisorScreen extends StatefulWidget {
  const AIAdvisorScreen({super.key});

  @override
  State<AIAdvisorScreen> createState() => _AIAdvisorScreenState();
}

class _AIAdvisorScreenState extends State<AIAdvisorScreen> {
  TextEditingController searchController = TextEditingController();

  List<String> searchHistory = [];

  @override
  void initState() {
    super.initState();
    loadSearchHistory();
  }

  void loadSearchHistory() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    List<String>? savedSearches = prefs.getStringList("searchHistory");

    if (savedSearches != null) {
      setState(() {
        searchHistory = savedSearches;
      });
    }
  }

  void searchStock() async {
    String symbol = searchController.text.toUpperCase().trim();

    if (symbol.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Please enter a stock symbol")));

      return;
    }

    SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      searchHistory.remove(symbol);
      searchHistory.insert(0, symbol);
    });

    await prefs.setStringList("searchHistory", searchHistory);

    searchController.clear();
  }

  void openStock(String symbol) {
    // Navigator.push(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) => StockDetailsScreen(symbol: symbol),
    //   ),
    // );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StockDetailsScreen2(search: symbol),
      ),
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),

      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xFF081F4D),
        foregroundColor: Colors.white,
        title: Text(
          "AI Advisor",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.all(25),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              "Search Stocks",
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),

            SizedBox(height: 8),

            Text(
              "Search for a stock to view its details and AI analysis.",
              style: TextStyle(color: Colors.grey.shade600, fontSize: 15),
            ),

            SizedBox(height: 25),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: searchController,

                    textCapitalization: TextCapitalization.characters,

                    decoration: InputDecoration(
                      hintText: "Enter stock symbol - Example GOOGL",

                      prefixIcon: Icon(Icons.search),

                      filled: true,
                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    onSubmitted: (value) {
                      searchStock();
                    },
                  ),
                ),

                SizedBox(width: 10),

                Container(
                  height: 58,

                  child: ElevatedButton(
                    onPressed: () {
                      searchStock();
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF081F4D),

                      foregroundColor: Colors.white,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),

                    child: Icon(Icons.search, size: 27),
                  ),
                ),
              ],
            ),

            SizedBox(height: 35),

            Text(
              "Recent Searches",
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: Color(0xFF081F4D),
              ),
            ),

            SizedBox(height: 15),

            if (searchHistory.isEmpty)
              Container(
                width: double.infinity,

                padding: EdgeInsets.all(30),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(18),
                ),

                child: Column(
                  children: [
                    Icon(Icons.search, size: 45, color: Colors.grey),

                    SizedBox(height: 10),

                    Text(
                      "No searches yet",
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                  ],
                ),
              ),

            if (searchHistory.isNotEmpty)
              ListView.builder(
                shrinkWrap: true,

                physics: NeverScrollableScrollPhysics(),

                itemCount: searchHistory.length,

                itemBuilder: (context, index) {
                  String symbol = searchHistory[index];

                  return Container(
                    margin: EdgeInsets.only(bottom: 12),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(15),

                      boxShadow: [
                        BoxShadow(color: Colors.grey.shade200, blurRadius: 5),
                      ],
                    ),

                    child: ListTile(
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 7,
                      ),

                      leading: Container(
                        width: 45,
                        height: 45,

                        decoration: BoxDecoration(
                          color: Color(0xFFE6F7ED),

                          borderRadius: BorderRadius.circular(10),
                        ),

                        child: Center(
                          child: Text(
                            symbol.substring(0, 1),

                            style: TextStyle(
                              fontSize: 20,

                              fontWeight: FontWeight.bold,

                              color: Color(0xFF081F4D),
                            ),
                          ),
                        ),
                      ),

                      title: Text(
                        symbol,

                        style: TextStyle(
                          fontSize: 18,

                          fontWeight: FontWeight.bold,

                          color: Color(0xFF081F4D),
                        ),
                      ),

                      subtitle: Text("View stock analysis"),

                      trailing: Icon(Icons.arrow_forward_ios, size: 18),

                      onTap: () {
                        openStock(symbol);
                      },
                    ),
                  );
                },
              ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
