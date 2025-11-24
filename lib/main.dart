import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CurrencyConverter(),
    );
  }
}

class CurrencyConverter extends StatefulWidget {
  const CurrencyConverter({super.key});
  @override
  State<CurrencyConverter> createState() => _CurrencyConverterState();
}

class _CurrencyConverterState extends State<CurrencyConverter> {
  final TextEditingController liraController = TextEditingController();
  final TextEditingController dollarController = TextEditingController();

  double exchangeRate = 89000;
  String resultFromLira = '';
  String resultFromDollar = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dollar Exchange"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Convert Lebanese Lira to Dollar:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: liraController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter amount in LBP",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                double? liras = double.tryParse(liraController.text);
                if (liras != null) {
                  setState(() {
                    resultFromLira = (liras / exchangeRate).toStringAsFixed(2) + " USD";
                  });
                }
              },
              child: const Text("Convert to Dollar"),
            ),
            const SizedBox(height: 10),
            Text(resultFromLira, style: const TextStyle(fontSize: 16)),

            const SizedBox(height: 30),

            const Text(
              "Convert Dollar to Lebanese Lira:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            TextField(
              controller: dollarController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Enter amount in USD",
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                double? dollars = double.tryParse(dollarController.text);
                if (dollars != null) {
                  setState(() {
                    resultFromDollar = (dollars * exchangeRate).toStringAsFixed(0) + " LBP";
                  });
                }
              },
              child: const Text("Convert to Lira"),
            ),
            const SizedBox(height: 10),
            Text(resultFromDollar, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
