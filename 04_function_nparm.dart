/*String tag({
  required String name, 
  String grade = 'B'}) {
    return '$name ($grade)';
}*/

String tag({
  required String name, 
  String grade = 'B'}) => '$name ($grade)';

double area(double w, double h) => w*h;
bool isPass(int score)=> score >=50;
void main() {
  print(isPass(72));
  print(area(3,4));
  print(tag(name: 'Ploy'));
  print(tag(name: 'Mint', grade: 'A'));
  //print(tag(grade: 'C+',name: 'Beam'));
  //print(tag(grade:'SSS', name:"Wizard"));
  //print(tag(grade: 'F'));
}