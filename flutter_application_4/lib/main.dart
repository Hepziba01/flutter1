import 'package:flutter/material.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

// ------------------------------------------------------
// MODEL CLASS
// ------------------------------------------------------
class Account {
  int? id;
  String accountHolder;
  double balance;

  Account({this.id, required this.accountHolder, required this.balance});

  factory Account.fromMap(Map<String, dynamic> json) {
    return Account(
      id: json['id'],
      accountHolder: json['accountHolder'],
      balance: json['balance'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'accountHolder': accountHolder,
      'balance': balance,
    };
  }
}

// ------------------------------------------------------
// DATABASE HELPER CLASS
// ------------------------------------------------------
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB("accounts.db");
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    Directory dir = await getApplicationDocumentsDirectory();
    String path = join(dir.path, fileName);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE accounts(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        accountHolder TEXT,
        balance REAL
      )
    ''');
  }

  Future<int> insertAccount(Account acc) async {
    final db = await instance.database;
    return await db.insert('accounts', acc.toMap());
  }

  Future<List<Account>> fetchAccounts() async {
    final db = await instance.database;
    final result = await db.query('accounts');

    return result.map((e) => Account.fromMap(e)).toList();
  }
}

// ------------------------------------------------------
// MAIN UI
// ------------------------------------------------------
void main() {
  runApp(MaterialApp(
    home: BankAccountManager(),
    debugShowCheckedModeBanner: false,
  ));
}

class BankAccountManager extends StatefulWidget {
  @override
  State<BankAccountManager> createState() => _BankAccountManagerState();
}

class _BankAccountManagerState extends State<BankAccountManager> {
  TextEditingController holderController = TextEditingController();
  TextEditingController balanceController = TextEditingController();

  List<Account> accounts = [];
  double totalMoney = 0;

  @override
  void initState() {
    super.initState();
    loadAccounts();
  }

  void loadAccounts() async {
    final list = await DatabaseHelper.instance.fetchAccounts();

    double sum = 0;
    for (var acc in list) {
      sum += acc.balance;
    }

    setState(() {
      accounts = list;
      totalMoney = sum;
    });
  }

  void saveAccount() async {
    String holder = holderController.text.trim();
    String balanceText = balanceController.text.trim();

    if (holder.isEmpty || balanceText.isEmpty) return;

    double bal = double.tryParse(balanceText) ?? 0;

    Account acc = Account(accountHolder: holder, balance: bal);

    await DatabaseHelper.instance.insertAccount(acc);

    holderController.clear();
    balanceController.clear();

    loadAccounts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simple Bank Account Manager"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              controller: holderController,
              decoration: InputDecoration(
                labelText: "Account Holder",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            TextField(
              controller: balanceController,
              decoration: InputDecoration(
                labelText: "Initial Balance",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: saveAccount,
              child: Text("Save Account"),
            ),

            SizedBox(height: 20),
            Text(
              "All Accounts",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView.builder(
                itemCount: accounts.length,
                itemBuilder: (context, index) {
                  Account acc = accounts[index];

                  return Card(
                    child: ListTile(
                      title: Text(acc.accountHolder),
                      subtitle:
                          Text("Balance: ₹${acc.balance.toStringAsFixed(2)}"),
                      trailing: acc.balance == 0
                          ? Text(
                              "Low Balance!",
                              style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold),
                            )
                          : null,
                    ),
                  );
                },
              ),
            ),

            Text(
              "Total Money: ₹${totalMoney.toStringAsFixed(2)}",
              style: TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green),
            )
          ],
        ),
      ),
    );
  }
}
