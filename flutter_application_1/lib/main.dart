import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: StudentInputScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class StudentInputScreen extends StatefulWidget {
  @override
  State<StudentInputScreen> createState() => _StudentInputScreenState();
}

class _StudentInputScreenState extends State<StudentInputScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController name = TextEditingController();
  TextEditingController reg = TextEditingController();
  TextEditingController s1 = TextEditingController();
  TextEditingController s2 = TextEditingController();
  TextEditingController s3 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Marks Entry")),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [

              // ========== Layouts & Widgets ==========
              Container(
                padding: EdgeInsets.all(15),
                color: Colors.blue[100],
                child: Text(
                  "Enter Your Details",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(height: 20),

              TextFormField(
                controller: name,
                decoration: InputDecoration(
                    labelText: "Name", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Enter Name" : null,
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: reg,
                decoration: InputDecoration(
                    labelText: "Registration Number",
                    border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Enter Reg No" : null,
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: s1,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: "Subject 1 Marks", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Enter Marks" : null,
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: s2,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: "Subject 2 Marks", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Enter Marks" : null,
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: s3,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: "Subject 3 Marks", border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Enter Marks" : null,
              ),
              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ResultScreen(
                          name: name.text,
                          reg: reg.text,
                          marks: [
                            int.parse(s1.text),
                            int.parse(s2.text),
                            int.parse(s3.text)
                          ],
                        ),
                      ),
                    );
                  }
                },
                child: Text("Calculate Results"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================================================================
//                   RESULT SCREEN (ALL EXPERIMENTS)
// ================================================================

class ResultScreen extends StatelessWidget {
  final String name;
  final String reg;
  final List<int> marks;

  ResultScreen({required this.name, required this.reg, required this.marks});

  @override
  Widget build(BuildContext context) {
    int total = marks.reduce((a, b) => a + b);
    double avg = total / marks.length;
    double percent = (total / 300) * 100;

    return Scaffold(
      appBar: AppBar(title: Text("Student Result")),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: ListView(
          children: [
            Card(
              elevation: 5,
              child: ListTile(
                leading: Icon(Icons.person),
                title: Text("Name: $name"),
                subtitle: Text("Reg No: $reg"),
              ),
            ),

            SizedBox(height: 10),

            // ========== Dynamic ListView.builder ==========
            Text("Subject Marks", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 10),

            Container(
              height: 200,
              child: ListView.builder(
                itemCount: marks.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.orange[100],
                    child: ListTile(
                      leading: Icon(Icons.book),
                      title: Text("Subject ${index + 1}"),
                      trailing: Text(
                        marks[index].toString(),
                        style: TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 20),

            Card(
              elevation: 5,
              child: ListTile(
                leading: Icon(Icons.calculate),
                title: Text("Total Marks: $total"),
                subtitle: Text("Average: ${avg.toStringAsFixed(2)}  |  Percentage: ${percent.toStringAsFixed(2)}%"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
