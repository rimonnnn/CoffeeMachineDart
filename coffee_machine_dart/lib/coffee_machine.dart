
enum CoffeeSize{
  COFFEE_SIZE_SMALL,
  COFFEE_SIZE_MEDIUM,
  COFFEE_SIZE_LARGE,
}
class CoffeeMachine{

  double _waterLevel = 0; //mille letter
  double _coffeeLevel = 0;

  CoffeeMachine(this._waterLevel, this._coffeeLevel);

  double get waterLevel => _waterLevel;

  set waterLevel(double value) {
    _waterLevel = value;
  }

  double get coffeeLevel => _coffeeLevel;

  set coffeeLevel(double value) {
    _coffeeLevel = value;
  } // gram

 void turnAvailableOptionsOn(){
   print('Options Available');

 }
 void fakeWaterAdd(double water){
   _waterLevel += water;
 }
 void fakeCoffeeAdd(double coffee){
    _coffeeLevel += coffee;
  }

  void turnAvailableOptionsOff(){
    print('Options Not Available');

  }

 bool _isWaterLevelEnough(CoffeeSize coffeeSize){
   if (coffeeSize == CoffeeSize.COFFEE_SIZE_SMALL && _waterLevel >= 200){
     return true;
   }
   else{
     return false;
   }
 }

 bool isCoffeeLevelEnough(CoffeeSize coffeeSize){
   if (coffeeSize == CoffeeSize.COFFEE_SIZE_SMALL && _coffeeLevel >= 10){
     return true;
   }
   else{
     return false;
   }

 }

 void warnWaterLevelLow(){
   print('Water level low');

 }
 void warnCoffeeLevelLow(){
   print('Coffee level low');

 }
  /// Coffee size 1 : Watter 100ml , Coffee 10g
  /// Coffee size 2 : Watter 200ml , Coffee 12g
  /// Coffee size 3 : Watter 300ml , Coffee 14g

  void makeCoffee(CoffeeSize coffeeSize) {
    // Turn options off
    turnAvailableOptionsOff();
    if (coffeeSize == CoffeeSize.COFFEE_SIZE_SMALL) {
      bool coffeeEnough = isCoffeeLevelEnough(coffeeSize);
      bool waterEnough = _isWaterLevelEnough(coffeeSize);
      if (waterEnough && coffeeEnough) {
        // Make Coffee
        _waterLevel -=200;
        _coffeeLevel -= 10;
        print('Coffee Ready');
        turnAvailableOptionsOn();
      }else{
        print('Water or Coffee Not enough');
    }
    }
  }
}