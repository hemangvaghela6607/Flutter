void main() {
  Animal a1 = Animal();
  a1.animalSound();
  Cat c1 = Cat();
  c1.animalSound();
}
class Animal{
  void animalSound(){
    print("Cat");
  }
}
class Cat extends Animal{
  void animalSound(){
    print("Meow");
  }
}
