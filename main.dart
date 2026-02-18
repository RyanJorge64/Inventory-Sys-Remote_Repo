import 'dart:io';
import 'prods.dart';

void main() {
  List<prods> products = [];

  print("Welcome to the Product Inventory Management System!");
  print('---------------------------------------------');

  while (true) {
    print("\nOptions:");
    print("1. Add a product");
    print("2. View Products");
    print("3. Sell Product");
    print("4. Exit");

    print("Choice: ");
    int choice = 0;
    try {
      choice = int.parse(stdin.readLineSync()!);
    } catch (e) {
      print("Invalid input. Please enter a NUMBER.");
      continue;
    }

    switch (choice) {
      case 1:
        print("Enter product name: ");
        String name = stdin.readLineSync()!;

        print("Enter product price: ");
        double price = double.parse(stdin.readLineSync()!);

        print("Enter product Quantity: ");
        int quantity = int.parse(stdin.readLineSync()!);

        prods newProduct = prods(name, price, quantity);
        products.add(newProduct);

        print("Product added successfully!");
        break;

      case 2:
        if (products.isEmpty) {
          print("No products available.");
        } else {
          for (int i = 0; i < products.length; i++) {
            print("\nProduct ${i + 1}");
            print("Name: ${products[i].getProdName()}");
            print("Price: ₱${products[i].getProdPrice()}");
            print("In Stock: ${products[i].getProdQuantity()}");
          }
        }
        break;

      case 3:
        if (products.isEmpty) {
          print("No products available to sell.");
          break;
        } else {
          for (int index = 0; index < products.length; index++) {
            print("${index + 1}. ${products[index].getProdName()} - ₱${products[index].getProdPrice()} ${products[index].getProdQuantity()}");
          }
          print("Select product number to sell: ");
          int productIndex = int.parse(stdin.readLineSync()!) - 1;

          if (productIndex >= 0 && productIndex < products.length) {
            var selectedProd = products[productIndex];

            print("Enter Amount: ");
            int amt = int.parse(stdin.readLineSync()!);

            if (amt > 0) {
              if (amt <= selectedProd.getProdQuantity()) {
                selectedProd.setProdQuantity(selectedProd.getProdQuantity() - amt);

                print("Successfully sold ${amt} units of ${selectedProd.getProdName()}");

                if (selectedProd.getProdQuantity() == 0) {
                  products.removeAt(productIndex);
                }

              }
            } else {
              print("Insufficient Stock");
            }
          } else {
            print("Invalid product number.");
          }
        }
        break;

      case 4:
        print("Exiting...");
        return; // stops the program

      default:
        print("Invalid choice. Please try again.");
    }
  }
}