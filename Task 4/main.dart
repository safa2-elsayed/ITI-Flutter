class person{
  String? name;
  int? age;

 person(this.name , this.age);

  void displayInfo(){
    print("Name : $name");
    print("Age : $age");
  }

}

class employee extends person{
  String? Position;
  static int count =0;

   employee(String name , int age ,this.Position) : super(name , age){
    count++;
   }

  void displayEmployee(){
    displayInfo();
    print("Position :$Position");
  }

}

class car {
  String? name;

  void start(){
    print("Car Started !");
  }
}


class tesla extends car {
  @override
  void start(){
    print("Tesla Started Silently");
  }
}

class toyota extends car {
  @override
  void start(){
    print("Toyota Engine Started");
  }
}

class BMW extends car {
  @override
  void start(){
    print("BMW Roars!");
  }
}

void testDrive(List<car> cars) {
  for (var car in cars) {
    car.start();
  }
}

class RentalCalculator {
  int? days ;
  double? dailyRate;

 static  calculateIncome(double dailyRate , int days){
    return dailyRate * days;
  }
}

enum days {
  saturday , sunday , monday , tuesday , wednesday , thuresday , friday
}



void main(){
 employee e1=employee("Lina",25 , "Manager");
 employee e2=employee("Reem" , 20 , "Flutter Developer");
 employee e3=employee("Ali" , 29 , "Android Developer");

 print("Total Employees: ${employee.count}");

car c1=tesla();
car c2=toyota();
car c3=BMW();

List<car> cars=[c1 , c2 ,c3];
testDrive(cars);


print("Total Incom per 30 Days is : ${RentalCalculator.calculateIncome(450.0, 30)}");

days today=days.friday;
switch(today){
  case days.friday :
  print("No Rentals Today - Weekend");
  default :
  print("entals are Available");
}

}