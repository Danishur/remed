// Abstract class Asset
abstract class Asset {
  String uid;
  String name;
  String image;
  
  Asset(this.uid, this.name, this.image);
  
  void showInfo();
  
  @override
  String toString() {
    return 'UID: $uid, Name: $name, Image: $image';
  }
}