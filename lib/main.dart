import 'package:flutter/material.dart';

void main() {
  runApp(const QuantityConverterApp());
}

class QuantityConverterApp extends StatelessWidget {
  const QuantityConverterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: QuantityConverterHome(),
    );
  }
}

class QuantityConverterHome extends StatefulWidget {
  const QuantityConverterHome({super.key});

  @override
  State<QuantityConverterHome> createState() => _QuantityConverterHomeState();
}

class _QuantityConverterHomeState extends State<QuantityConverterHome> {
  String selectedQuantity = "Length";
  String? fromUnit;
  String? toUnit;
  double? inputValue;
  double? result;

  final TextEditingController _controller = TextEditingController();

  final Map<String, List<String>> units = {
    "Length": ["metre", "kilometre", "feet", "miles"],
    "Weight": ["kilogram", "gram", "pound", "ounce"],
    "Time": ["second", "minute", "hour"],
    "Speed": ["m/s", "km/h", "mph"]
  };

  void convert() {
  if (inputValue == null || fromUnit == null || toUnit == null) return;

  double value = inputValue!;

  if (selectedQuantity == "Length") {
    if (fromUnit == "metre" && toUnit == "kilometre") {
      result = value / 1000;
    } else if (fromUnit == "kilometre" && toUnit == "metre") {
      result = value * 1000;
    } else if (fromUnit == "metre" && toUnit == "feet") {
      result = value * 3.28084;
    } else if (fromUnit == "feet" && toUnit == "metre") {
      result = value / 3.28084;
    } else if (fromUnit == "miles" && toUnit == "metre") {
      result = value * 1609.34;
    } else if (fromUnit == "metre" && toUnit == "miles") {
      result = value / 1609.34;
    } else if (fromUnit == toUnit) {
      result = value;
    }
  }

  else if (selectedQuantity == "Weight") {
    if (fromUnit == "kilogram" && toUnit == "gram") {
      result = value * 1000;
    } else if (fromUnit == "gram" && toUnit == "kilogram") {
      result = value / 1000;
    } else if (fromUnit == "kilogram" && toUnit == "pound") {
      result = value * 2.20462;
    } else if (fromUnit == "pound" && toUnit == "kilogram") {
      result = value / 2.20462;
    } else if (fromUnit == "kilogram" && toUnit == "ounce") {
      result = value * 35.274;
    } else if (fromUnit == "ounce" && toUnit == "kilogram") {
      result = value / 35.274;
    } else if (fromUnit == toUnit) {
      result = value;
    }
  }

  else if (selectedQuantity == "Time") {
    if (fromUnit == "second" && toUnit == "minute") {
      result = value / 60;
    } else if (fromUnit == "minute" && toUnit == "second") {
      result = value * 60;
    } else if (fromUnit == "minute" && toUnit == "hour") {
      result = value / 60;
    } else if (fromUnit == "hour" && toUnit == "minute") {
      result = value * 60;
    } else if (fromUnit == "second" && toUnit == "hour") {
      result = value / 3600;
    } else if (fromUnit == "hour" && toUnit == "second") {
      result = value * 3600;
    } else if (fromUnit == toUnit) {
      result = value;
    }
  }

  else if (selectedQuantity == "Speed") {
    if (fromUnit == "m/s" && toUnit == "km/h") {
      result = value * 3.6;
    } else if (fromUnit == "km/h" && toUnit == "m/s") {
      result = value / 3.6;
    } else if (fromUnit == "m/s" && toUnit == "mph") {
      result = value * 2.23694;
    } else if (fromUnit == "mph" && toUnit == "m/s") {
      result = value / 2.23694;
    } else if (fromUnit == "km/h" && toUnit == "mph") {
      result = value / 1.609;
    } else if (fromUnit == "mph" && toUnit == "km/h") {
      result = value * 1.609;
    } else if (fromUnit == toUnit) {
      result = value;
    }
  }

  setState(() {});
}



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Quantity Converter")),
      body: Column(
        children: [
        
          DropdownButton<String>(
            isExpanded: true,
            value: selectedQuantity,
            items: units.keys.map((quantity) {
              return DropdownMenuItem(
                value: quantity,
                child: Text(quantity),
              );
            }).toList(),
            onChanged: (newQ) {
              setState(() {
                selectedQuantity = newQ!;
                fromUnit = null;
                toUnit = null;
              });
            },
          ),

          
          TextField(
            controller: _controller,
            decoration: const InputDecoration(labelText: "Enter value"),
            keyboardType: TextInputType.number,
            onChanged: (val) {
              setState(() {
                inputValue = double.tryParse(val);
              });
            },
          ),


          SizedBox(height: 30,),

          
          DropdownButton<String>(
            isExpanded: true,
            value: fromUnit,
            hint: const Text("From Unit"),
            items: units[selectedQuantity]!.map((unit) {
              return DropdownMenuItem(value: unit, child: Text(unit));
            }).toList(),
            onChanged: (newUnit) {
              setState(() {
                fromUnit = newUnit;
              });
            },
          ),

          SizedBox(height: 30,),


          DropdownButton<String>(
            isExpanded: true,
            value: toUnit,
            hint: const Text("To Unit"),
            items: units[selectedQuantity]!.map((unit) {
              return DropdownMenuItem(value: unit, child: Text(unit));
            }).toList(),
            onChanged: (newUnit) {
              setState(() {
                toUnit = newUnit;
              });
            },
          ),

        

          SizedBox(height: 30,),


          ElevatedButton(
            onPressed: convert,
            child: const Text("Convert"),
          ),

          
          if (result != null)
            Text("Result: $result $toUnit"),
        ],
      ),
    );
  }
}
