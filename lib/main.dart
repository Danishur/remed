import 'asset.dart';
import 'character.dart';
import 'weapon.dart';
import 'item.dart';

void main() {
  print('=== DEMONSTRASI OBJECT ASET GAME ===\n');
  
  Character hero = Character(
    'CHR001',
    'Aragorn',
    'hero.png',
    10,
    150.5,
    75.0,
  );
  
  Weapon sword = Weapon(
    'WPN001',
    'Excalibur',
    'sword.png',
    45.5,
    'Sword',
    100,
  );
  
  Item potion = Item(
    'ITM001',
    'Health Potion',
    'potion.png',
    5,
    'Mengembalikan 50 HP saat digunakan',
  );
  
  print('1. DEMONSTRASI CHARACTER:');
  hero.showInfo();
  hero.attack('Goblin');
  
  print('\n2. DEMONSTRASI WEAPON:');
  sword.showInfo();
  sword.enhanceDamage(10.5);
  sword.checkDurability();
  
  print('\n3. DEMONSTRASI ITEM:');
  potion.showInfo();
  potion.consume(2);
  potion.addQuantity(3);
  
  print('\n4. DEMONSTRASI POLYMORPHISM:');
  List<Asset> assets = [hero, sword, potion];
  
  for (var asset in assets) {
    print('\nAsset dalam list:');
    print('Tipe: ${asset.runtimeType}');
    print('Info: $asset');
    
    asset.showInfo();
    
    if (asset is Character) {
      asset.attack('Dragon');
    } else if (asset is Weapon) {
      asset.enhanceDamage(5);
    } else if (asset is Item) {
      asset.consume(1);
    }
  }
  
  print('\n5. DEMONSTRASI OVERRIDING:');
  print('toString() dari Character:');
  print(hero);
  
  print('\ntoString() dari Weapon:');
  print(sword);
  
  print('\ntoString() dari Item:');
  print(potion);
}