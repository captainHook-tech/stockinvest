class Stock {
  final String symbol;
  final int shares;
  final double purchasePrice;

  Stock({required this.symbol, required this.shares, required this.purchasePrice});
  //
  // double get purchasePrice => _purchasePrice;
  //
  // set purchasePrice(double value) {
  //   _purchasePrice = value;
  // }
  //
  // int get noShares => _noShares;
  //
  // set noShares(int value) {
  //   _noShares = value;
  // }
  //
  // String get symbol => _symbol;
  //
  // set symbol(String value) {
  //   _symbol = value;
  // }

  // Convert Object to JSON Map
  Map<String, dynamic> toJson() => {
    'symbol': symbol,
    'shares': shares,
    'price': purchasePrice
  };

  // Create Object from JSON Map
  factory Stock.fromJson(Map<String, dynamic> json) => Stock(
    symbol: json['symbol'],
    shares: json['shares'],
    purchasePrice: json['price']
  );

}