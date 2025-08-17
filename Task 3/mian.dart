class student {
  String? _name;
  int?_id;
  List<double>? _grades;

  student(){
    _name="safaa";
    _id=1;
    _grades=[100.0,99.0,98.0];
  }

  student.parameterized(this._name, this._id, this._grades);

  student.withoutGrades(this._name , this._id) {
    _grades=[];
  }

  student.constant(){
  _name = " Lina ";
  _id = 100;
  _grades= const [];
 }

 void setName(String name) =>_name=name ;
 void setId(int id) => _id=id ;
 void setGrades(double grade) {
  if(grade >=0 && grade <=100){
    _grades!.add(grade);
  }else {
    print("Invalid grade ! It must be in this range (0 : 100 )");
  }
 } 

 String? getName() => _name ;
 int? getId() => _id ;
 List<double>? getGrades() => _grades;

double getGPA(){
  if (_grades!.isEmpty) return 0.0;
    double sum = 0;
    for (var grade in _grades!) {
      sum += grade;
    }
    return sum / _grades!.length;
}

bool isPassed(){
  double avg  =getGPA();
  if(avg>=60)
  return true;
  else 
  return false;
}


}
void main(){

 student s1 =student();
 student s2 =student.parameterized("arwa", 2, [100.0 , 99.0 ,96.0]);
 student s3 =student.withoutGrades("faten", 150);

 s3.setGrades(99.0);
 s3.setGrades(85.0);
 s3.setGrades(90.0);
   
  List<student> students=[s1 , s2 , s3]; 

  for(student s in students){
    print("Name : ${s.getName()}");
    print("ID : ${s.getId()}");
    print("GPA : ${s.getGPA().toStringAsFixed(2)}");
    print("Status : ${s.isPassed() ? ' Pass' : 'Fail'}");

   print("==============================");
  }
}