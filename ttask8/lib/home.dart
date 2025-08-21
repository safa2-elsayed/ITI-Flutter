import 'package:flutter/material.dart';
import 'person.dart';

class HomeScreen extends StatefulWidget {
  final List<Person> students;

  HomeScreen({required this.students});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late List<Person> students;

  void initState() {
    super.initState();
    students = widget.students;
  }

  void addStudent(Person student) {
    setState(() {
      students.add(student);
    });
  }

  @override
  Widget build(BuildContext context) {
    return students.isEmpty
        ? Center(child: Text("No Students Added"))
        : SingleChildScrollView(
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columns: const [
            DataColumn(label: Text("Name")),
            DataColumn(label: Text("Gender")),
            DataColumn(label: Text("Address")),
            DataColumn(label: Text("Age")),
            DataColumn(label: Text("Description")),
            DataColumn(label: Text("Image")),
          ],
          rows: students.map(
                (s) =>
                DataRow(
                  cells: [
                    DataCell(Text(s.name)),
                    DataCell(Text(s.gender)),
                    DataCell(Text(s.address)),
                    DataCell(Text("${s.age}")),
                    DataCell(Text(s.description)),
                    DataCell(
                      CircleAvatar(
                        backgroundImage: NetworkImage(s.image),
                      ),
                    ),
                  ],
                ),
          ).toList(),
        ),
      ),
    );
  }
}