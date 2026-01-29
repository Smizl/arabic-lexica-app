import 'package:flutter/material.dart';
import '../database/db_helper.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  String error = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1C1B18),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Регистрация",
              style: TextStyle(
                color: Color(0xFFD6B36A),
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 30),

            _field(emailCtrl, "Email"),
            _field(passCtrl, "Пароль", obscure: true),

            if (error.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(error, style: const TextStyle(color: Colors.red)),
              ),

            const SizedBox(height: 24),

            ElevatedButton(
              style: _buttonStyle(),
              onPressed: () async {
                final email = emailCtrl.text.trim();
                final password = passCtrl.text.trim();

                if (email.isEmpty || password.isEmpty) {
                  setState(() {
                    error = "Заполните все поля";
                  });
                  return;
                }

                if (!email.contains('@')) {
                  setState(() {
                    error = "Неверный email";
                  });
                  return;
                }

                if (password.length < 4) {
                  setState(() {
                    error = "Пароль должен быть минимум 4 символа";
                  });
                  return;
                }

                final ok = await DBHelper.instance.registerUser(
                  email,
                  password,
                );

                if (ok) {
                  Navigator.pop(context);
                } else {
                  setState(() {
                    error = "Аккаунт уже существует";
                  });
                }
              },
              child: const Text("Создать аккаунт"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(TextEditingController c, String hint, {bool obscure = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: c,
        obscureText: obscure,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.white38),
          filled: true,
          fillColor: const Color(0xFF2A2925),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFD6B36A),
      foregroundColor: Colors.black,
      minimumSize: const Size(double.infinity, 50),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    );
  }
}
