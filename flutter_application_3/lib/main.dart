import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: TipCalculator(),
    debugShowCheckedModeBanner: false,
  ));
}

class TipCalculator extends StatefulWidget {
  @override
  State<TipCalculator> createState() => _TipCalculatorState();
}

class _TipCalculatorState extends State<TipCalculator> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController bill = TextEditingController();
  TextEditingController tipPercent = TextEditingController();

  bool showResult = false;
  double tipAmount = 0;
  double totalAmount = 0;

  void calculateTip() {
    double billValue = double.parse(bill.text);
    double tipValue = double.parse(tipPercent.text);

    tipAmount = (billValue * tipValue) / 100;
    totalAmount = billValue + tipAmount;

    setState(() {
      showResult = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tip Calculator")),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: ListView(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  Container(
                    padding: EdgeInsets.all(15),
                    color: Colors.green[100],
                    child: Text(
                      "Enter Bill & Tip Details",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 20),

                  TextFormField(
                    controller: bill,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Bill Amount",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        v!.isEmpty ? "Enter Bill Amount" : null,
                  ),

                  SizedBox(height: 15),

                  TextFormField(
                    controller: tipPercent,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      labelText: "Tip Percentage (%)",
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) =>
                        v!.isEmpty ? "Enter Tip %" : null,
                  ),

                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        calculateTip();
                      }
                    },
                    child: Text("Calculate Tip"),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // ------- RESULT SECTION -------
            if (showResult) ...[
              Card(
                elevation: 5,
                child: ListTile(
                  leading: Icon(Icons.money),
                  title: Text("Tip Amount"),
                  trailing: Text(
                    "₹${tipAmount.toStringAsFixed(2)}",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              SizedBox(height: 10),

              Card(
                elevation: 5,
                child: ListTile(
                  title: Text("Total Amount to Pay"),
                  trailing: Text(
                    "₹${totalAmount.toStringAsFixed(2)}",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
