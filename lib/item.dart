import 'asset.dart';

class Item extends Asset {
  int quantity;
  String description;
  
  Item(
    String uid,
    String name,
    String image,
    this.quantity,
    this.description,
  ) : super(uid, name, image);
  
  void consume(int amount) {
    if (amount <= quantity) {
      quantity -= amount;
      print('Menggunakan $amount $name. Sisa: $quantity');
      if (quantity == 0) {
        print('$name sudah habis!');
      }
    } else {
      print('Tidak cukup $name! Hanya tersedia $quantity');
    }
  }
  
  void addQuantity(int amount) {
    quantity += amount;
    print('Menambah $amount $name. Total sekarang: $quantity');
  }
  
  @override
  void showInfo() {
    print('=== Item Info ===');
    print('UID: $uid');
    print('Name: $name');
    print('Quantity: $quantity');
    print('Description: $description');
    print('=================');
  }
  
  @override
  String toString() {
    return '${super.toString()}, Quantity: $quantity, Description: $description';
  }
}