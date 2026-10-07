class Animal{
  String sex;
  int age;
  Animal(this.sex, this.age);

  void info(){
    print("Jenis kelamin adlah : $sex");
    print("Umur adalah : $age tahun");
  }
}

void main() {
  Animal animal = Animal("Male", 2);
  animal.info();
}