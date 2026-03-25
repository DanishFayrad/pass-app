import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class PasswordGeneratorScreen extends StatefulWidget {
  const PasswordGeneratorScreen({super.key});

  @override
  State<PasswordGeneratorScreen> createState() => _PasswordGeneratorScreenState();
}

class _PasswordGeneratorScreenState extends State<PasswordGeneratorScreen> {
  final TextEditingController _controller = TextEditingController();

  double _length = 12;
  bool _uppercase = true;
  bool _lowercase = true;
  bool _numbers = true;
  bool _symbols = false;

  String generatePassword() {
    const upper = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
    const lower = 'abcdefghijklmnopqrstuvwxyz';
    const nums = '0123456789';
    const sym = '!@#\$%^&*()_+';

    String chars = '';
    if (_uppercase) chars += upper;
    if (_lowercase) chars += lower;
    if (_numbers) chars += nums;
    if (_symbols) chars += sym;

    if (chars.isEmpty) return '';

    final rand = Random();
    return List.generate(_length.toInt(),
            (index) => chars[rand.nextInt(chars.length)]).join();
  }

  String getStrength(String password) {
    if (password.length < 8) return "Weak";
    if (password.length < 12) return "Medium";
    return "Strong";
  }

  @override
  void initState() {
    super.initState();
    _controller.text = generatePassword();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xff0F172A),
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Generate Password",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close, color: Colors.white),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Password Field
          TextField(
            controller: _controller,
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xff1E293B),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              suffixIcon: IconButton(
                icon: const Icon(Icons.copy, color: Colors.white),
                onPressed: () {
                  Clipboard.setData(
                      ClipboardData(text: _controller.text));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Copied")),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Strength
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Strength: ${getStrength(_controller.text)}",
              style: TextStyle(
                color: getStrength(_controller.text) == "Strong"
                    ? Colors.green
                    : Colors.orange,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Length Slider
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Length", style: TextStyle(color: Colors.white)),
              Text(_length.toInt().toString(),
                  style: const TextStyle(color: Colors.white)),
            ],
          ),

          Slider(
            value: _length,
            min: 6,
            max: 32,
            activeColor: Colors.blue,
            onChanged: (value) {
              setState(() {
                _length = value;
                _controller.text = generatePassword();
              });
            },
          ),

          // Switches
          _buildSwitch("Uppercase", _uppercase, (v) {
            setState(() {
              _uppercase = v;
              _controller.text = generatePassword();
            });
          }),
          _buildSwitch("Lowercase", _lowercase, (v) {
            setState(() {
              _lowercase = v;
              _controller.text = generatePassword();
            });
          }),
          _buildSwitch("Numbers", _numbers, (v) {
            setState(() {
              _numbers = v;
              _controller.text = generatePassword();
            });
          }),
          _buildSwitch("Symbols", _symbols, (v) {
            setState(() {
              _symbols = v;
              _controller.text = generatePassword();
            });
          }),

          const SizedBox(height: 20),

          // Generate Button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                final pass = generatePassword();
                Navigator.pop(context, pass);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child:  Text("Use Password",style: TextStyle(color: Colors.white),),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSwitch(String title, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      title: Text(title, style: const TextStyle(color: Colors.white)),
      activeColor: Colors.blue,
    );
  }
}