import 'asset.dart';

class Weapon extends Asset {
  double damage;
  String type;
  int durability;
  
  Weapon(
    String uid,
    String name,
    String image,
    this.damage,
    this.type,
    this.durability,
  ) : super(uid, name, image);
  
  void enhanceDamage(double enhancement) {
    double oldDamage = damage;
    damage += enhancement;
    print('$name damage ditingkatkan dari $oldDamage menjadi $damage');
  }
  
  void checkDurability() {
    if (durability <= 0) {
      print('$name sudah rusak!');
    } else if (durability < 10) {
      print('$name hampir rusak! Durability: $durability');
    } else {
      print('$name durability: $durability');
    }
  }
  
  @override
  void showInfo() {
    print('=== Weapon Info ===');
    print('UID: $uid');
    print('Name: $name');
    print('Type: $type');
    print('Damage: $damage');
    print('Durability: $durability');
    print('===================');
  }
  
  @override
  String toString() {
    return '${super.toString()}, Damage: $damage, Type: $type, Durability: $durability';
  }
}