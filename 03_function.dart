/*String greet(String name, int age){
  return 'Hi $name, age $age';
}*/
String greet({
  required String name,
  int age=18
})=>'Hi $name, age $age';
void main() {
  //print(greet('Pote', 21));
  //print(greet('Maple', 21));
  print(greet(age: 21, name : 'Chitsanupong'));
}