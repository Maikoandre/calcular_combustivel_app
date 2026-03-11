import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculadora de Combustível',
      theme: ThemeData(
        // This is the theme of your application.
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),

      home: Scaffold(
        appBar: AppBar(title: const Text('Calculadora de Combustível')),
        body: const MyForm(),
      ),
    );
  }
}

class MyForm extends StatefulWidget {
  const MyForm({super.key});

  @override
  State<MyForm> createState() => _MyFormState();
}

class _MyFormState extends State<MyForm> {
  final myController = TextEditingController();
  final myController2 = TextEditingController();
  String resultado = '';

  @override
  void dispose() {
    myController.dispose();
    myController2.dispose();
    super.dispose();
  }

  void calcular() {
    var gasolina = double.tryParse(myController.text);
    var etanol = double.tryParse(myController2.text);

    if (gasolina == null || etanol == null) {
      return;
    }

    setState(() {
      if (etanol <= gasolina * 0.7) {
        resultado = 'Vale a pena comprar etanol';
      } else {
        resultado = 'Vale a pena comprar gasolina';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 8, vertical: 16),
        child: Column(
          children: [
            Text(
              'Preço da gasolina',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            buildTextField(controller: myController),
            SizedBox(height: 12),
            Text(
              'Preço do etanol',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            buildTextField(controller: myController2),
            SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calcular,
                child: Text('Calcular'),
              ),
            ),

            SizedBox(height: 25),

            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  resultado,
                  style: TextStyle(fontSize: 25),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField({required TextEditingController controller}) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Digite o preço',
        prefixIcon: Icon(Icons.attach_money),
      ),
    );
  }
}
