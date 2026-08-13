import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:myapp/api/stock_api.dart';
import 'package:myapp/constants/utility.dart';
import 'package:myapp/model/stock.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'add_stock_screen.dart';

class PortfolioScreen extends StatefulWidget {
  const PortfolioScreen({super.key});

  @override
  State<PortfolioScreen> createState() => _PortfolioScreenState();
}

class _PortfolioScreenState extends State<PortfolioScreen> {
  List<Stock> allStocks = [];

  bool isLoading = false;

  Future<List<Stock>> getStockList() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();

    final String? stockString = prefs.getString('allStocks');

    if (stockString == null || stockString.isEmpty) {
      return [];
    }

    final List<dynamic> jsonList = jsonDecode(stockString);

    return jsonList.map((json) => Stock.fromJson(json)).toList();
  }

  @override
  void initState() {
    super.initState();
    loadStocks();
  }

  void loadStocks() async {
    setState(() {
      isLoading = true;
    });
    allStocks = await getStockList();
    getPrice();
  }

  List<double> currentPrices = [];

  void getPrice() async {
    StockApi api = StockApi();
    currentPrices = [];
    for (var s in allStocks) {
      double price = await api.getCurrentPrice(s.symbol.toString());
      currentPrices.add(price);
      print(price);
    }
    setState(() {
      isLoading = false;
    });
  }

  // TEMPORARY STOCK DATA
  // Later this data will come from the stocks the user adds

  // List<String> stockSymbols = ["AAPL", "MSFT", "GOOGL"];
  //
  //  List<String> companyNames = [
  //    "Apple Inc.",
  //    "Microsoft Corp.",
  //    "Alphabet Inc.",
  //  ];

  //  List<double> shares = [5, 5, 4];

  // Price the user bought each stock for

  //List<double> purchasePrices = [190.00, 415.00, 199.50];

  // TEMPORARY CURRENT PRICES
  // Later the API will update these values

  // CALCULATE TOTAL MONEY INVESTED

  double calculateInvested() {
    double total = 0;

    for (var s in allStocks) {
      total += (s.shares * s.purchasePrice);
    }
    // for (int i = 0; i < stockSymbols.length; i++) {
    //   total = total + (shares[i] * purchasePrices[i]);
    // }

    return total;
  }

  // CALCULATE CURRENT PORTFOLIO VALUE

  double calculateCurrentValue() {
    double total = 0;
    if (currentPrices.isNotEmpty) {
      for (int i = 0; i < allStocks.length; i++) {
        total += (allStocks[i].shares * currentPrices[i]);
      }
      // for (int i = 0; i < stockSymbols.length; i++) {
      //   total = total + (shares[i] * currentPrices[i]);
      // }
    }
    return total;
  }

  // CALCULATE PROFIT / LOSS FOR ONE STOCK

  double calculateStockProfit(int index) {
    double boughtValue =
        allStocks[index].shares * allStocks[index].purchasePrice;

    double currentValue = allStocks[index].shares * currentPrices[index];

    return currentValue - boughtValue;
  }

  // CALCULATE PERCENTAGE CHANGE FOR ONE STOCK

  double calculateStockPercentage(int index) {
    double profit = calculateStockProfit(index);

    double boughtValue =
        allStocks[index].shares * allStocks[index].purchasePrice;

    if (boughtValue == 0) {
      return 0;
    }

    return (profit / boughtValue) * 100;
  }

  // REFRESH

  void refreshPortfolio() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    await preferences.clear();

    setState(() {
      // FOR NOW:
      // this simply refreshes the calculations.

      // LATER:
      // your API code will update currentPrices here.
    });

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Portfolio refreshed")));
  }

  @override
  Widget build(BuildContext context) {
    double invested = calculateInvested();

    double currentValue = calculateCurrentValue();

    double totalProfit = currentValue - invested;

    double totalPercentage = 0;

    if (invested != 0) {
      totalPercentage = (totalProfit / invested) * 100;
    }

    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),

      appBar: AppBar(
        backgroundColor: Color(0xFF081F4D),

        foregroundColor: Colors.white,

        title: Text("My Portfolio"),

        centerTitle: true,

        actions: [
          IconButton(
            onPressed: () {
              refreshPortfolio();
            },

            icon: Icon(Icons.refresh),
          ),
        ],
      ),

      // bottomSheet: Container(
      //   margin: EdgeInsets.all(10),
      //   child: addStockButton(),
      // ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          var result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddStockScreen()),
          );

          if (result) {
            //refresh
            print("Refreshing on stock added");
            loadStocks();
          }
        },
        child: Icon(Icons.add, color: Colors.white),
        backgroundColor: Color(0xFF081F4D),
      ),

      body: SingleChildScrollView(
        child: isLoading
            ? Center(child: CircularProgressIndicator(color: Color(0xFF081F4D)))
            : Column(
                children: [
                  // BLUE TOP AREA
                  Container(
                    width: double.infinity,

                    color: Color(0xFF081F4D),

                    padding: EdgeInsets.only(left: 20, right: 20, bottom: 30),

                    child: Row(
                      children: [
                        // TOTAL VALUE
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.all(5),

                            padding: EdgeInsets.all(20),

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(18),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  "Total Value",
                                  style: TextStyle(color: Colors.grey),
                                ),

                                SizedBox(height: 10),

                                Text(
                                  "\$${currentValue.toStringAsFixed(2)}",

                                  style: TextStyle(
                                    fontSize: 22,

                                    fontWeight: FontWeight.bold,

                                    color: Color(0xFF081F4D),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // INVESTED
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.all(5),

                            padding: EdgeInsets.all(20),

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(18),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  "Invested",
                                  style: TextStyle(color: Colors.grey),
                                ),

                                SizedBox(height: 10),

                                Text(
                                  "\$${invested.toStringAsFixed(2)}",

                                  style: TextStyle(
                                    fontSize: 22,

                                    fontWeight: FontWeight.bold,

                                    color: Color(0xFF081F4D),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // PROFIT / LOSS CARD
                  Container(
                    width: double.infinity,

                    margin: EdgeInsets.symmetric(horizontal: 20),

                    padding: EdgeInsets.all(22),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        Text(
                          "Profit / Loss",

                          style: TextStyle(fontSize: 16, color: Colors.grey),
                        ),

                        SizedBox(height: 10),

                        Text(
                          "${totalProfit >= 0 ? "+" : "-"}\$${totalProfit.abs().toStringAsFixed(2)} "
                          "(${totalPercentage >= 0 ? "+" : ""}${totalPercentage.toStringAsFixed(2)}%)",

                          style: TextStyle(
                            fontSize: 24,

                            fontWeight: FontWeight.bold,

                            color: totalProfit >= 0 ? Colors.green : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 30),

                  // HOLDINGS TITLE
                  Container(
                    width: double.infinity,

                    margin: EdgeInsets.symmetric(horizontal: 20),

                    child: Text(
                      "Holdings",

                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 15),

                  //My Stocks

                  // allStocks.isEmpty
                  //     ? Text(
                  //   "No stocks added yet",
                  //   style: TextStyle(
                  //     color: Colors.grey,
                  //   ),
                  // )
                  //     : ListView.builder(
                  //   shrinkWrap: true,
                  //   physics:
                  //   NeverScrollableScrollPhysics(),
                  //   itemCount: allStocks.length,
                  //   itemBuilder: (context, index) {
                  //     Stock stock =
                  //     allStocks[index];
                  //
                  //     return Container(
                  //       margin: EdgeInsets.only(
                  //         left: 25,
                  //         right: 25,
                  //         bottom: 12,
                  //       ),
                  //       padding: EdgeInsets.all(18),
                  //       decoration: BoxDecoration(
                  //         color: Colors.white,
                  //         borderRadius:
                  //         BorderRadius.circular(15),
                  //         boxShadow: [
                  //           BoxShadow(
                  //             color:
                  //             Colors.grey.shade200,
                  //             blurRadius: 5,
                  //           ),
                  //         ],
                  //       ),
                  //       child: Row(
                  //         mainAxisAlignment:
                  //         MainAxisAlignment
                  //             .spaceBetween,
                  //         children: [
                  //           Column(
                  //             crossAxisAlignment:
                  //             CrossAxisAlignment
                  //                 .start,
                  //             children: [
                  //               Text(
                  //                 stock.symbol,
                  //                 style: TextStyle(
                  //                   fontSize: 18,
                  //                   fontWeight:
                  //                   FontWeight.bold,
                  //                 ),
                  //               ),
                  //
                  //               SizedBox(height: 5),
                  //
                  //               Text(
                  //                 "${stock.shares} shares",
                  //                 style: TextStyle(
                  //                   color: Colors.grey,
                  //                 ),
                  //               ),
                  //             ],
                  //           ),
                  //
                  //           Text(
                  //             "\$${(stock.shares * stock.purchasePrice).toStringAsFixed(2)}",
                  //             style: TextStyle(
                  //               fontSize: 17,
                  //               fontWeight:
                  //               FontWeight.bold,
                  //               color:
                  //               Color(0xFF081F4D),
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     );
                  //   },
                  // ),

                  // STOCK CARDS
                  allStocks.isEmpty
                      ? Text(
                          "No stocks added yet",
                          style: TextStyle(color: Colors.grey),
                        )
                      : ListView.builder(
                          shrinkWrap: true,

                          physics: NeverScrollableScrollPhysics(),

                          itemCount: allStocks.length,

                          itemBuilder: (context, index) {
                            double stockValue =
                                allStocks[index].shares * currentPrices[index];

                            double profit = calculateStockProfit(index);

                            double percentage = calculateStockPercentage(index);

                            return Container(
                              margin: EdgeInsets.only(
                                left: 20,
                                right: 20,
                                bottom: 15,
                              ),

                              padding: EdgeInsets.all(20),

                              decoration: BoxDecoration(
                                color: Colors.white,

                                borderRadius: BorderRadius.circular(18),

                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.shade200,
                                    blurRadius: 5,
                                  ),
                                ],
                              ),

                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,

                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,

                                        children: [
                                          Text(
                                            allStocks[index].symbol,

                                            style: TextStyle(
                                              fontSize: 20,

                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),

                                          SizedBox(height: 5),
                                          // Text(
                                          //   companyNames[index],
                                          //
                                          //   style: TextStyle(color: Colors.grey),
                                          // ),
                                        ],
                                      ),

                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,

                                        children: [
                                          Text(
                                            "\$${stockValue.toStringAsFixed(2)}",

                                            style: TextStyle(
                                              fontSize: 18,

                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),

                                          SizedBox(height: 5),

                                          Text(
                                            "${percentage >= 0 ? "+" : ""}${percentage.toStringAsFixed(2)}%",

                                            style: TextStyle(
                                              color: percentage >= 0
                                                  ? Colors.green
                                                  : Colors.red,

                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),

                                  Divider(height: 30),

                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,

                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,

                                        children: [
                                          Text(
                                            "${allStocks[index].shares.toStringAsFixed(0)} Shares",
                                          ),

                                          SizedBox(height: 5),

                                          Text(
                                            "Bought at \$${allStocks[index].purchasePrice.toStringAsFixed(2)}",

                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),

                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,

                                        children: [
                                          Text(
                                            "Current  \$${currentPrices[index].toStringAsFixed(2)}",
                                          ),

                                          SizedBox(height: 5),

                                          Text(
                                            "Profit  ${profit >= 0 ? "+" : "-"}\$${profit.abs().toStringAsFixed(2)}",

                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,

                                              color: profit >= 0
                                                  ? Colors.green
                                                  : Colors.red,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),

                  SizedBox(height: 15),

                  // ADD STOCK BUTTON
                  SizedBox(height: 30),
                ],
              ),
      ),
    );
  }

  Widget addStockButton() {
    return Container(
      width: double.infinity,

      margin: EdgeInsets.symmetric(horizontal: 20),

      child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddStockScreen()),
          );
        },

        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF081F4D),

          foregroundColor: Colors.white,

          padding: EdgeInsets.all(18),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),

        child: Text("+ ADD STOCK"),
      ),
    );
  }
}
