import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: TipInputScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

// ================================================================
//                       INPUT SCREEN
// ================================================================

class TipInputScreen extends StatefulWidget {
  @override
  State<TipInputScreen> createState() => _TipInputScreenState();
}

class _TipInputScreenState extends State<TipInputScreen> {
  final _formKey = GlobalKey<FormState>();

  TextEditingController bill = TextEditingController();
  TextEditingController tipPercent = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tip Calculator")),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Container(
                padding: EdgeInsets.all(15),
                color: Colors.green[100],
                child: Text(
                  "Enter Tip Details",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),

              SizedBox(height: 20),

              TextFormField(
                controller: bill,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: "Bill Amount",
                    border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Enter Bill Amount" : null,
              ),

              SizedBox(height: 15),

              TextFormField(
                controller: tipPercent,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    labelText: "Tip Percentage (%)",
                    border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? "Enter Tip %" : null,
              ),

              SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    double billValue = double.parse(bill.text);
                    double tipValue = double.parse(tipPercent.text);

                    double tipAmount = (billValue * tipValue) / 100;
                    double totalAmount = billValue + tipAmount;

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TipResultScreen(
                          bill: billValue,
                          tipPercent: tipValue,
                          tipAmount: tipAmount,
                          totalAmount: totalAmount,
                        ),
                      ),
                    );
                  }
                },
                child: Text("Calculate Tip"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ================================================================
//                         RESULT SCREEN
// ================================================================

class TipResultScreen extends StatelessWidget {
  final double bill;
  final double tipPercent;
  final double tipAmount;
  final double totalAmount;

  TipResultScreen({
    required this.bill,
    required this.tipPercent,
    required this.tipAmount,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tip Calculation Result")),

      body: Padding(
        padding: EdgeInsets.all(15),
        child: ListView(
          children: [
            // Bill Details Card
            Card(
              elevation: 5,
              child: ListTile(
                leading: Icon(Icons.receipt),
                title: Text("Bill Amount: ₹${bill.toStringAsFixed(2)}"),
                subtitle: Text("Tip Percentage: ${tipPercent.toStringAsFixed(2)}%"),
              ),
            ),

            SizedBox(height: 20),

            // Tip Amount
            Card(
              color: Colors.orange[100],
              elevation: 5,
              child: ListTile(
                leading: Icon(Icons.money),
                title: Text("Tip Amount"),
                trailing: Text(
                  "₹${tipAmount.toStringAsFixed(2)}",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            SizedBox(height: 20),

            // Total Amount
            Card(
              elevation: 5,
              child: ListTile(
                leading: Icon(Icons.calculate),
                title: Text("Total Amount to Pay"),
                trailing: Text(
                  "₹${totalAmount.toStringAsFixed(2)}",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
