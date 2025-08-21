import 'package:flutter/material.dart';
import 'person.dart';

class AddScreen extends StatefulWidget {
  final Function(Person) onAdd;

  AddScreen({required this.onAdd});

  @override
  _AddScreenState createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final _formKey = GlobalKey<FormState>();
  String name = "";
  String address = "";
  int age = 0;
  String image = "";
  String description = "";
  String selectedGender="";

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      Person student = Person(
        name: name,
        address: address,
        age: age,
        image: image,
        description: description,
        gender: selectedGender,
      );
      widget.onAdd(student);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
            TextFormField(
              decoration: InputDecoration(labelText: "Name"),
              validator: (value) =>
              value!.isEmpty ? "Please enter name" : null,
              onSaved: (value) => name = value!,
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Address"),
              validator: (value) =>
              value!.isEmpty ? "Please enter address" : null,
              onSaved: (value) => address = value!,
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Age"),
              keyboardType: TextInputType.number,
              validator: (value) =>
              value!.isEmpty ? "Please enter age" : null,
              onSaved: (value) => age = int.parse(value!),
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Image URL"),
              validator: (value) =>
              value!.isEmpty ? "Please enter image URL" : null,
              onSaved: (value) => image = value!,
            ),
            TextFormField(
              decoration: InputDecoration(labelText: "Description"),
              validator: (value) =>
              value!.isEmpty ? "Please enter description" : null,
              onSaved: (value) => description = value!,
            ),
        SizedBox(height: 25,),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Gender", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            Row(
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedGender == "Male" ? Colors.blue : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      selectedGender = "Male";
                    });
                  },
                  child: Text("Male"),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedGender == "Female" ? Colors.pink : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      selectedGender = "Female";
                    });
                  },
                  child: Text("Female"),
                ),
              ],
            ),
          ],
        ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit,
              child: Text("Add Student"),
            ),
          ],
        ),
      ),
    );
  }
}
