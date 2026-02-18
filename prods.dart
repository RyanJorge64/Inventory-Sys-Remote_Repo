class prods {
  String _productName;
  double _productPrice;
  int _quantity;

  prods(this._productName, this._productPrice, this._quantity);

  String getProdName() => _productName;
  double getProdPrice() => _productPrice;
  int getProdQuantity() => _quantity;

  void setProdName(String name) => _productName = name;
  void setProdPrice(double price) => _productPrice = price;
  void setProdQuantity(int quantity) => _quantity = quantity;
}