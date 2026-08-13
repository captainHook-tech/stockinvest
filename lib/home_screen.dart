import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:myapp/model/stock.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'add_stock_screen.dart';
import 'welcome_screen.dart';
import 'portfolio_screen.dart';
import 'user_profile_screen.dart';
import 'ai_advisor_screen.dart';

class HomeScreen extends StatefulWidget {
  String name;

  HomeScreen({required this.name});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List allStocks = [];
  int currentIndex = 0;

  Future<List> getStockList() async {
    final SharedPreferences prefs =
    await SharedPreferences.getInstance();

    final String? stockString =
    prefs.getString('allStocks');

    if (stockString == null || stockString.isEmpty) {
      return [];
    }

    final List<dynamic> jsonList =
    jsonDecode(stockString);

    return jsonList
        .map((json) => Stock.fromJson(json))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    loadStocks();
  }

  void loadStocks() async {
    allStocks = await getStockList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: 70,
                left: 25,
                right: 25,
                bottom: 75,
              ),
              color: Color(0xFF081F4D),
              child: Row(
                mainAxisAlignment:
                MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Good Morning,\n${widget.name} 👋",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 27,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  IconButton(
                    onPressed: () async {
                      SharedPreferences prefs =
                      await SharedPreferences
                          .getInstance();

                      await prefs.setBool(
                        "loggedIn",
                        false,
                      );

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              WelcomeScreen(),
                        ),
                      );
                    },
                    icon: Icon(
                      Icons.logout,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

            Transform.translate(
              offset: Offset(0, -50),
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(
                  horizontal: 25,
                ),
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade300,
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Portfolio Value",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      "\$0.00",
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF081F4D),
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      allStocks.isEmpty
                          ? "Start by adding your first stock"
                          : "${allStocks.length} stocks in your portfolio",
                      style: TextStyle(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(
                horizontal: 25,
              ),
              child: Text(
                "Quick Actions",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 15),

            Container(
              width: double.infinity,
              height: 110,
              margin: EdgeInsets.symmetric(
                horizontal: 25,
              ),
              child: ElevatedButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>
                          AddStockScreen(),
                    ),
                  );

                  loadStocks();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  Color(0xFFE6F7ED),
                  foregroundColor:
                  Color(0xFF081F4D),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                ),
                child: Row(
                  mainAxisAlignment:
                  MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add,
                      size: 35,
                    ),

                    SizedBox(width: 10),

                    Text(
                      "Add Stock",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 35),

            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(
                horizontal: 25,
              ),
              child: Text(
                "Your Stocks",
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            SizedBox(height: 20),

            allStocks.isEmpty
                ? Text(
              "No stocks added yet",
              style: TextStyle(
                color: Colors.grey,
              ),
            )
                : ListView.builder(
              shrinkWrap: true,
              physics:
              NeverScrollableScrollPhysics(),
              itemCount: allStocks.length,
              itemBuilder: (context, index) {
                Stock stock =
                allStocks[index];

                return Container(
                  margin: EdgeInsets.only(
                    left: 25,
                    right: 25,
                    bottom: 12,
                  ),
                  padding: EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                    BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color:
                        Colors.grey.shade200,
                        blurRadius: 5,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Text(
                            stock.symbol,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 5),

                          Text(
                            "${stock.shares} shares",
                            style: TextStyle(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),

                      Text(
                        "\$${(stock.shares * stock.purchasePrice).toStringAsFixed(2)}",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight:
                          FontWeight.bold,
                          color:
                          Color(0xFF081F4D),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

            SizedBox(height: 40),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xFF081F4D),
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.white,
        currentIndex: 0,

        onTap: (index) {
          if (index == 0) {
          }

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    PortfolioScreen(),
              ),
            );
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AIAdvisorScreen(),
              ),
            );
          }

          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    UserProfileScreen(),
              ),
            );
          }
        },

        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.account_balance_wallet_outlined,
            ),
            label: "Portfolio",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome),
            label: "AI Advisor",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}