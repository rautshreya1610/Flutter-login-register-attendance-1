import 'package:flutter/material.dart';
import 'package:login_project/configurations.dart';

class RegisterPage extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => RegisterPageState();
}

class RegisterPageState extends State<RegisterPage> {

  final TextEditingController userIdController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmController = TextEditingController();

  // password rules
  bool hasLower = false;
  bool hasUpper = false;
  bool hasDigit = false;
  bool hasSymbol = false;
  bool hasLength = false;

  String? confirmError;

  // ✅ NEW: email availability
  bool isEmailAvailable = false;
  String? emailError;

  /// ✅ CHECK EMAIL AVAILABILITY
  void checkEmail(String value) {
    bool exists = false;

    for (var cred in Configurations.credentials) {
      if (cred['userid']!.toLowerCase() == value.toLowerCase()) {
        exists = true;
        break;
      }
    }

    setState(() {
      if (value.isEmpty) {
        emailError = null;
        isEmailAvailable = false;
      }
      else if (exists) {
        emailError = "Email already registered";
        isEmailAvailable = false;
      }
      else {
        emailError = null;
        isEmailAvailable = true;
      }
    });
  }

  /// LIVE PASSWORD VALIDATION
  void checkPassword(String value) {
    setState(() {
      hasLower = RegExp(r'[a-z]').hasMatch(value);
      hasUpper = RegExp(r'[A-Z]').hasMatch(value);
      hasDigit = RegExp(r'[0-9]').hasMatch(value);
      hasSymbol = RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(value);
      hasLength = value.length >= 8;
    });
  }

  /// CONFIRM PASSWORD CHECK
  void checkConfirm(String value) {
    setState(() {
      if (value != passwordController.text) {
        confirmError = "Password does not match";
      } else {
        confirmError = null;
      }
    });
  }

  /// RULE UI
  Widget buildRule(bool condition, String text) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: condition ? Colors.green : Colors.red,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Icon(
            condition ? Icons.check : Icons.close,
            color: Colors.white,
          ),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  void validate() {

    if (confirmError == null &&
        hasLower &&
        hasUpper &&
        hasDigit &&
        hasSymbol &&
        hasLength &&
        isEmailAvailable) {   // ✅ added condition

      // SAVE USER
      Configurations.credentials.add({
        'userid': userIdController.text,
        'password': passwordController.text
      });

      // GO BACK TO LOGIN PAGE
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Registration Successful")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Register'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [

              /// USER ID
              TextField(
                controller: userIdController,
                onChanged: checkEmail,   // ✅ added
                decoration: InputDecoration(
                  labelText: 'User ID',
                  errorText: emailError,   // ✅ added
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  suffixIcon: isEmailAvailable   // ✅ GREEN TICK
                      ? const Icon(Icons.check_circle, color: Colors.green)
                      : null,
                ),
              ),

              const SizedBox(height: 15),

              /// PASSWORD
              TextField(
                controller: passwordController,
                obscureText: true,
                onChanged: checkPassword,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              /// PASSWORD RULES
              buildRule(hasLower, "At least 1 lowercase character"),
              buildRule(hasUpper, "At least 1 uppercase character"),
              buildRule(hasDigit, "At least 1 digit"),
              buildRule(hasSymbol, "At least 1 symbol"),
              buildRule(hasLength, "At least 8 characters"),

              const SizedBox(height: 15),

              /// CONFIRM PASSWORD
              TextField(
                controller: confirmController,
                obscureText: true,
                onChanged: checkConfirm,
                decoration: InputDecoration(
                  labelText: 'Confirm Password',
                  errorText: confirmError,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: validate,
                child: const Text("Register"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}