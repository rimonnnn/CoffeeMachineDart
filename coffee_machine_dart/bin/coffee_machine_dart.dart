
import 'package:coffee_machine_dart/coffee_machine.dart';

void main() {
  print('Hello world');
  var machine1 = CoffeeMachine(100, 300);
  machine1.fakeCoffeeAdd(200);
  machine1.fakeWaterAdd(1000);
  machine1.waterLevel = 100;
  machine1.makeCoffee(CoffeeSize.COFFEE_SIZE_SMALL);

}

