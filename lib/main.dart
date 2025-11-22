import 'package:flutter/material.dart';

void main() => runApp(const CalculatorApp());

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculator',
      theme: ThemeData(
        primaryColor: const Color(0xFF2D3142),
        fontFamily: 'Roboto',
      ),
      home: const CalculatorScreen(),
    );
  }
}

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _display = '0';
  double _num1 = 0;
  double _num2 = 0;
  String _operation = '';

  void onButtonPressed(String value) {
    if (value == "C") {
      setState(() {
        _display = "0";
        _num1 = 0;
        _num2 = 0;
        _operation = '';
      });
      return;
    }

    if (value == "CE") {
      setState(() {
        if (_display.length > 1) {
          _display = _display.substring(0, _display.length - 1);
        } else {
          _display = "0";
        }
      });
      return;
    }

    if (RegExp(r'^[0-9]$').hasMatch(value)) {
      setState(() {
        _display = _display == "0" ? value : _display + value;
      });
      return;
    }

    if (value == ".") {
      if (!_display.contains(".")) {
        setState(() {
          _display += ".";
        });
      }
      return;
    }

    if (value == "±") {
      setState(() {
        if (_display.startsWith("-")) {
          _display = _display.substring(1);
        } else {
          _display = "-$_display";
        }
      });
      return;
    }

    if (["+", "-", "×", "÷"].contains(value)) {
      _num1 = double.parse(_display);
      _operation = value;
      _display = "0";
      return;
    }

    if (value == "%") {
      setState(() {
        _display = (double.parse(_display) / 100).toString();
      });
      return;
    }

    if (value == "=") {
      _num2 = double.parse(_display);
      double result = 0;

      switch (_operation) {
        case "+":
          result = _num1 + _num2;
          break;
        case "-":
          result = _num1 - _num2;
          break;
        case "×":
          result = _num1 * _num2;
          break;
        case "÷":
          if (_num2 == 0) {
            setState(() {
              _display = "Error";
            });
            return;
          }
          result = _num1 / _num2;
          break;
      }

      setState(() {
        _display = result.toString();
      });
    }
  }

  Widget calcButton(String text, double fontSize) {
    return ElevatedButton(
      onPressed: () => onButtonPressed(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4F5D75),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.zero,
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w400,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget buildButtonRow(List<String> row, double fontSize) {
    return Expanded(
      child: Row(
        children: row
            .map(
              (text) => Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: calcButton(text, fontSize),
            ),
          ),
        )
            .toList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;
    double buttonFontSize = (screen.width / 22).clamp(16, 26);
    double resultFontSize = (screen.width / 14).clamp(22, 36);

    return Scaffold(
      backgroundColor: const Color(0xFF2D3142),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Display
            Expanded(
              flex: 2,
              child: Container(
                width: double.infinity,
                alignment: Alignment.bottomRight,
                child: Text(
                  _display,
                  style: TextStyle(
                    fontSize: resultFontSize,
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // ROWS OF BUTTONS (NO SCROLL REQUIRED)
            Expanded(
              flex: 6,
              child: Column(
                children: [
                  buildButtonRow(["C", "CE", "%", "÷"], buttonFontSize),
                  buildButtonRow(["7", "8", "9", "×"], buttonFontSize),
                  buildButtonRow(["4", "5", "6", "-"], buttonFontSize),
                  buildButtonRow(["1", "2", "3", "+"], buttonFontSize),
                  buildButtonRow(["±", "0", ".", "="], buttonFontSize),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
