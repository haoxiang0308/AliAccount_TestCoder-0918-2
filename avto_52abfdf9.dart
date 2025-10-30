class Avto {
  String marka;
  int god;

  Avto(this.marka, this.god);

  @override
  String toString() {
    return 'Avto(marka: $marka, god: $god)';
  }
}

void main() {
  // Пример использования класса
  Avto myCar = Avto('Toyota', 2020);
  print(myCar);
}