import 'package:flutter/material.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String _input = '0';
  String _result = '';
  String _operator = '';
  double _firstOperand = 0;
  bool _shouldResetInput = false;

  void _onDigitPressed(String digit) {
    setState(() {
      if (_input == '0' || _shouldResetInput) {
        _input = digit;
        _shouldResetInput = false;
      } else {
        _input += digit;
      }
    });
  }

  void _onDecimalPressed() {
    setState(() {
      if (_shouldResetInput) {
        _input = '0.';
        _shouldResetInput = false;
        return;
      }
      if (!_input.contains('.')) {
        _input += '.';
      }
    });
  }

  void _onOperatorPressed(String operator) {
    setState(() {
      if (_operator.isNotEmpty && !_shouldResetInput) {
        _calculate();
      }
      _firstOperand = double.parse(_input);
      _operator = operator;
      _shouldResetInput = true;
    });
  }

  void _calculate() {
    if (_operator.isEmpty) return;

    final double secondOperand = double.parse(_input);
    double result = 0;

    switch (_operator) {
      case '+':
        result = _firstOperand + secondOperand;
        break;
      case '-':
        result = _firstOperand - secondOperand;
        break;
      case '×':
        result = _firstOperand * secondOperand;
        break;
      case '÷':
        if (secondOperand == 0) {
          setState(() {
            _result = 'Cannot divide by zero';
            _operator = '';
            _shouldResetInput = true;
          });
          return;
        }
        result = _firstOperand / secondOperand;
        break;
    }

    setState(() {
      if (result == result.truncateToDouble()) {
        _input = result.toInt().toString();
      } else {
        _input = result.toStringAsFixed(8).replaceAll(RegExp(r'0+$'), '');
      }
      _result = '';
      _operator = '';
      _firstOperand = 0;
      _shouldResetInput = true;
    });
  }

  void _onEqualsPressed() {
    _calculate();
  }

  void _onClearPressed() {
    setState(() {
      _input = '0';
      _result = '';
      _operator = '';
      _firstOperand = 0;
      _shouldResetInput = false;
    });
  }

  void _onBackspacePressed() {
    setState(() {
      if (_input.length > 1) {
        _input = _input.substring(0, _input.length - 1);
      } else {
        _input = '0';
      }
    });
  }

  void _onPercentPressed() {
    setState(() {
      final double value = double.parse(_input);
      final double percentValue = value / 100;
      if (percentValue == percentValue.truncateToDouble()) {
        _input = percentValue.toInt().toString();
      } else {
        _input = percentValue.toString();
      }
    });
  }

  void _onNegatePressed() {
    setState(() {
      if (_input != '0') {
        if (_input.startsWith('-')) {
          _input = _input.substring(1);
        } else {
          _input = '-$_input';
        }
      }
    });
  }

  Widget _buildButton(
    String label, {
    Color? backgroundColor,
    Color? textColor,
    int flex = 1,
    VoidCallback? onPressed,
  }) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor ?? const Color(0xFF333333),
            foregroundColor: textColor ?? Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.symmetric(vertical: 20),
            elevation: 0,
          ),
          child: Text(
            label,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  String get _displayOperator {
    if (_operator.isEmpty) return '';
    return ' $_operator';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1C1E),
      appBar: AppBar(
        title: const Text('Calculator'),
        backgroundColor: const Color(0xFF1C1C1E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Display
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                alignment: Alignment.bottomRight,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    if (_operator.isNotEmpty)
                      Text(
                        '${_formatNumber(_firstOperand)}$_displayOperator',
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.grey,
                        ),
                      ),
                    const SizedBox(height: 8),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerRight,
                      child: Text(
                        _input,
                        style: const TextStyle(
                          fontSize: 56,
                          fontWeight: FontWeight.w300,
                          color: Colors.white,
                        ),
                        maxLines: 1,
                      ),
                    ),
                    if (_result.isNotEmpty)
                      Text(
                        _result,
                        style: const TextStyle(
                          fontSize: 18,
                          color: Colors.redAccent,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            // Buttons
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      _buildButton(
                        'C',
                        backgroundColor: const Color(0xFFA5A5A5),
                        textColor: Colors.black,
                        onPressed: _onClearPressed,
                      ),
                      _buildButton(
                        '+/-',
                        backgroundColor: const Color(0xFFA5A5A5),
                        textColor: Colors.black,
                        onPressed: _onNegatePressed,
                      ),
                      _buildButton(
                        '%',
                        backgroundColor: const Color(0xFFA5A5A5),
                        textColor: Colors.black,
                        onPressed: _onPercentPressed,
                      ),
                      _buildButton(
                        '÷',
                        backgroundColor: const Color(0xFFFF9500),
                        onPressed: () => _onOperatorPressed('÷'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('7', onPressed: () => _onDigitPressed('7')),
                      _buildButton('8', onPressed: () => _onDigitPressed('8')),
                      _buildButton('9', onPressed: () => _onDigitPressed('9')),
                      _buildButton(
                        '×',
                        backgroundColor: const Color(0xFFFF9500),
                        onPressed: () => _onOperatorPressed('×'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('4', onPressed: () => _onDigitPressed('4')),
                      _buildButton('5', onPressed: () => _onDigitPressed('5')),
                      _buildButton('6', onPressed: () => _onDigitPressed('6')),
                      _buildButton(
                        '-',
                        backgroundColor: const Color(0xFFFF9500),
                        onPressed: () => _onOperatorPressed('-'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton('1', onPressed: () => _onDigitPressed('1')),
                      _buildButton('2', onPressed: () => _onDigitPressed('2')),
                      _buildButton('3', onPressed: () => _onDigitPressed('3')),
                      _buildButton(
                        '+',
                        backgroundColor: const Color(0xFFFF9500),
                        onPressed: () => _onOperatorPressed('+'),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      _buildButton(
                        '0',
                        flex: 2,
                        onPressed: () => _onDigitPressed('0'),
                      ),
                      _buildButton('.', onPressed: _onDecimalPressed),
                      _buildButton(
                        '=',
                        backgroundColor: const Color(0xFFFF9500),
                        onPressed: _onEqualsPressed,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatNumber(double number) {
    if (number == number.truncateToDouble()) {
      return number.toInt().toString();
    }
    return number.toString();
  }
}
