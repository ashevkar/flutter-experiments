import 'package:flutter/material.dart';

// StatelessWidget
// class CurrencyConverterMaterialPages extends StatelessWidget {
//   const CurrencyConverterMaterialPages({super.key});

//StatefulWidget
class CurrencyConverterMaterialPage extends StatefulWidget {
  const CurrencyConverterMaterialPage({super.key});
  @override
  State<CurrencyConverterMaterialPage> createState() =>
      _CurrencyConverterMaterialPage();
}

class _CurrencyConverterMaterialPage extends State<CurrencyConverterMaterialPage> {
    double result = 0;
  final TextEditingController textEditingController = TextEditingController();

  void convert(){
      result = double.parse(textEditingController.text)  * 74.0; 
      // setState(() {
      //   result;
      // });// Assuming conversion rate of 74.0
  }

  @override
  Widget build(BuildContext context) {
    print("Inside WidgetBuild ");
    return Scaffold(
      backgroundColor: Colors.blue[100],
      appBar: AppBar(
        title: const Text(
          'Currency Converter',
          style: TextStyle(
            color: Color.fromARGB(255, 45, 59, 140),
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [Icon(Icons.logout)],
        backgroundColor: Colors.blue[100],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'INR ${result!=0 ? result.toStringAsFixed(2) : 0}',
                style: const TextStyle(
                  fontSize: 24,
                  color: const Color.fromARGB(255, 45, 59, 140),
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextField(
                controller: textEditingController,
                style: TextStyle(color: Colors.black87),
                decoration: InputDecoration(
                  hintText: 'Enter the amount in USD',
                  hintStyle: TextStyle(color: Colors.black54),
                  prefixIcon: Icon(Icons.monetization_on_outlined),
                  prefixIconColor: Colors.black54,
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                    borderRadius: BorderRadius.all(Radius.circular(20)),
                  ),
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    convert();                  });
                  // if (kDebugMode) {
                  //   print('Material Page button pressed');
                  // }
                },
                // style:  ButtonStyle(
                //   elevation: WidgetStatePropertyAll(30),
                //   backgroundColor: WidgetStatePropertyAll(Colors.pink),
                //   foregroundColor: WidgetStatePropertyAll(Colors.white),
                //   minimumSize: WidgetStatePropertyAll(Size(double.infinity, 40)),
                // ),
                style: TextButton.styleFrom(
                  elevation: 30,
                  backgroundColor: Colors.pink,
                  foregroundColor: Colors.white,
                  minimumSize: Size(double.infinity, 40),
                ),
                child: const Text('Convert'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
