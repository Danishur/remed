import 'asset.dart';

class Character extends Asset {
  int level;
  double health;
  double mana;
  
  Character(
    String uid,
    String name,
    String image,
    this.level,
    this.health,
    this.mana,
  ) : super(uid, name, image);
  
  void attack(String target) {
    print('$name menyerang $target dengan serangan dasar!');
  }
  
  @override
  void showInfo() {
    print('=== Character Info ===');
    print('UID: $uid');
    print('Name: $name');
    print('Level: $level');
    print('Health: $health');
    print('Mana: $mana');
    print('====================');
  }
  
  @override
  String toString() {
    return '${super.toString()}, Level: $level, Health: $health, Mana: $mana';
  }
}