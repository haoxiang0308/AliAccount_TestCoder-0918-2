class Car {
  String brand;
  int year;

  Car(this.brand, this.year);
}

void main() {
  var myCar = Car("Toyota", 2022);
  print('Car: ${myCar.brand}, Year: ${myCar.year}');
}