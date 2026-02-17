import 'package:flutter/cupertino.dart';

class CurrencyConverterCupertino extends StatefulWidget {
  const CurrencyConverterCupertino({super.key});

  @override
  State<CurrencyConverterCupertino> createState() =>
      _CurrencyConverterCupertinoState();
}

class _CurrencyConverterCupertinoState
    extends State<CurrencyConverterCupertino> {
  double result = 0;
  final TextEditingController textEditingController = TextEditingController();
  void convert() {
    setState(() {
          result = double.parse(textEditingController.text) * 74.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    // print("Inside WidgetBuild ");
    return CupertinoPageScaffold(
      backgroundColor: const Color.fromARGB(255, 182, 217, 255),
      navigationBar: CupertinoNavigationBar(
        middle: const Text(
          'Currency Converter',
          style: TextStyle(
            color: Color.fromARGB(255, 45, 59, 140),
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'INR ${result != 0 ? result.toStringAsFixed(2) : result.toStringAsFixed(0)}',
                style: const TextStyle(
                  fontSize: 24,
                  color:  Color.fromARGB(255, 45, 59, 140),
                  fontWeight: FontWeight.bold,
                ),
              ),
              CupertinoTextField(
                controller: textEditingController,
                placeholder: "Enter the amount in USD",
                prefix: Icon(CupertinoIcons.money_dollar),
                style: TextStyle(color: Color.fromARGB(255, 45, 45, 45)),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Color.fromARGB(255, 45, 45, 45),
                    width: 1,
                  ),
                  borderRadius: BorderRadius.circular(5),
                ),
                // keyboardType: TextInputType.numberWithOptions(decimal: true),
              ),
              const SizedBox(width: double.infinity, height: 10),
              CupertinoButton(
                onPressed: (){
                  convert();
                },
                color: Color.fromARGB(255, 225, 39, 120),
                borderRadius: BorderRadius.circular(20),

                child: const Text(
                  'Convert',
                  style: TextStyle(
                    color: Color.fromARGB(255, 255, 255, 255),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
