import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pattama World',
      theme: ThemeData(
        fontFamily: 'maa',
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 107, 156, 146),
        ),
        primarySwatch: Colors.blue,
      ),
      home: const MyHomePage(title: 'Pattama Shop'),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController price = TextEditingController();
  final TextEditingController amount = TextEditingController();
  final TextEditingController change = TextEditingController();
  final TextEditingController receiveMoney = TextEditingController();
  double total = 0;
  double changeMoney = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              'Pattama Shop',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                backgroundColor: const Color.fromARGB(255, 196, 240, 219),
                color: Colors.cyan,
              ),
            ),
            Image.asset("assets/lisa.PNG", height: 150),
            SizedBox(height: 20),
            priceTextField("Price", price),
            amountTextField(),
            calculateButton(),
            showTotalText(),
            receiveTextField(),
            changeCalculateButton(),
            showChangeText(),
          ],
        ),
      ),
    );
  }

  Widget priceTextField(String text, TextEditingController control) {
    return TextField(
      controller: control,
      style: const TextStyle(fontFamily: 'maa'),
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "text",
        labelStyle: const TextStyle(fontFamily: 'maa'),
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }

  Widget amountTextField() {
    return TextField(
      controller: amount,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "amount of items",
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }

  Widget calculateButton() {
    return ElevatedButton(
      onPressed: () {
        if (price.text.isNotEmpty && amount.text.isNotEmpty) {
          setState(() {
            total = double.parse(price.text) * double.parse(amount.text);
          });
        }
      },
      child: Text("Calculate Total"),
    );
  }

  Widget showTotalText() {
    return Text("total: $total Baht");
  }

  Widget receiveTextField() {
    return TextField(
      controller: receiveMoney,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: "get money",
      ),
      keyboardType: TextInputType.number,
      inputFormatters: <TextInputFormatter>[
        FilteringTextInputFormatter.digitsOnly,
      ],
    );
  }

  Widget changeCalculateButton() {
    return ElevatedButton(
      onPressed: () {
        if (receiveMoney.text.isNotEmpty) {
          double received = double.parse(receiveMoney.text);
          if (received < total) {
            ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text("money is not enough")));
          } else {
            setState(() {
              changeMoney = received - total;
            });
          }
        }
      },
      child: Text("Calculate Change"),
    );
  }

  Widget showChangeText() {
    return Text("change : $changeMoney Baht");
  }
}
