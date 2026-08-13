import 'package:flutter/material.dart';
import 'package:myapp/model/stock.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class AddStockScreen extends StatefulWidget {
  const AddStockScreen({super.key});

  @override
  State createState() => _AddStockScreenState();
}

class _AddStockScreenState extends State {
  TextEditingController stockController = TextEditingController();

  TextEditingController sharesController = TextEditingController();

  TextEditingController priceController = TextEditingController();

  double totalAmount = 0;

  List allStocks = [];

  // SAVE STOCK

  void saveStock() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();

    // GET OLD SAVED STOCKS

    String? oldStockString = preferences.getString("allStocks");

    if (oldStockString != null) {
      List oldStocks = jsonDecode(oldStockString);

      allStocks.clear();

      for (var stock in oldStocks) {
        allStocks.add(Stock.fromJson(stock));
      }
    }

    // CREATE NEW STOCK

    Stock s = Stock(
      symbol: stockController.text.toString(),

      shares: int.parse(sharesController.text),

      purchasePrice: double.parse(priceController.text.toString()),
    );

    // ADD NEW STOCK TO OLD STOCKS

    allStocks.add(s);

    // CONVERT ALL STOCKS TO JSON

    String stockString = jsonEncode(
      allStocks.map((stock) => stock.toJson()).toList(),
    );

    // SAVE ALL STOCKS
    preferences.setString("allStocks", stockString);
    Navigator.pop(context, true);
  }

  // CALCULATE INVESTMENT AMOUNT

  void calculateAmount() {
    if (sharesController.text.isNotEmpty && priceController.text.isNotEmpty) {
      double shares = double.parse(sharesController.text);

      double price = double.parse(priceController.text);

      setState(() {
        totalAmount = shares * price;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F8FC),

      appBar: AppBar(
        title: Text("Add Stock"),

        backgroundColor: Color(0xFF081F4D),

        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30),

            // TITLE
            Container(
              width: double.infinity,

              margin: EdgeInsets.symmetric(horizontal: 30),

              child: Text(
                "Add a Stock",

                style: TextStyle(
                  fontSize: 28,

                  fontWeight: FontWeight.bold,

                  color: Color(0xFF081F4D),
                ),
              ),
            ),

            SizedBox(height: 30),

            // STOCK SYMBOL
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),

              child: TextField(
                controller: stockController,

                decoration: InputDecoration(
                  hintText: "Stock Symbol - Example AAPL",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            // NUMBER OF SHARES
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),

              child: TextField(
                controller: sharesController,

                keyboardType: TextInputType.number,

                onChanged: (value) {
                  calculateAmount();
                },

                decoration: InputDecoration(
                  hintText: "Number of Shares",

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            // PURCHASE PRICE
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),

              child: TextField(
                controller: priceController,

                keyboardType: TextInputType.number,

                onChanged: (value) {
                  calculateAmount();
                },

                decoration: InputDecoration(
                  hintText: "Purchase Price Per Share",

                  prefixIcon: Icon(Icons.attach_money),

                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            SizedBox(height: 25),

            // TOTAL INVESTMENT
            Container(
              width: double.infinity,

              margin: EdgeInsets.symmetric(horizontal: 30),

              padding: EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Color(0xFFE6F7ED),

                borderRadius: BorderRadius.circular(15),
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text("Total Investment"),

                  SizedBox(height: 8),

                  Text(
                    "\$${totalAmount.toStringAsFixed(2)}",

                    style: TextStyle(
                      fontSize: 27,

                      fontWeight: FontWeight.bold,

                      color: Color(0xFF081F4D),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 30),

            // ADD TO PORTFOLIO BUTTON
            Container(
              width: double.infinity,

              margin: EdgeInsets.symmetric(horizontal: 30),

              child: ElevatedButton(
                onPressed: () {
                  if (stockController.text.isEmpty ||
                      sharesController.text.isEmpty ||
                      priceController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Please enter all stock details")),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("${stockController.text} added")),
                    );

                    saveStock();
                  }
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF081F4D),

                  foregroundColor: Colors.white,

                  padding: EdgeInsets.all(18),
                ),

                child: Text("ADD TO PORTFOLIO"),
              ),
            ),

            SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
