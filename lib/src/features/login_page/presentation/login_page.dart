import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/features/login_page/presentation/register_page.dart';

// ignore: must_be_immutable
class LoginPage extends StatefulWidget {
  AuthRepository auth;
  LoginPage({super.key, required this.auth});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final RegExp reEmail = RegExp(r".*@.*\..*");
  final RegExp reSign = RegExp(r"[!@#\$%^&*()]");
  final RegExp reLowerCase = RegExp(r"[a-z]");
  final RegExp reUppercase = RegExp(r"[A-Z]");
  final RegExp reDigits = RegExp(r"\d");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text("Login"),
                  TextFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "E-Mail",
                      hintText: "Geben sie eine E-Mail ein.",
                    ),
                    controller: _emailCtrl,
                    autovalidateMode: AutovalidateMode.always,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Das Feld muss befüllt werden.";
                      }
                      if (!reEmail.hasMatch(value)) {
                        return "Es muss eine gültige E-Mail Adresse eingegeben werden.";
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Passwort",
                      hintText: "Geben sie ein Passwort ein.",
                    ),
                    controller: _passwordCtrl,
                    autovalidateMode: AutovalidateMode.always,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return "Das Feld muss befüllt werden.";
                      }
                      if (value.length < 8) {
                        return "Das Password muss mehr als 8 Zeichen enthalten.";
                      }
                      if (!reSign.hasMatch(value)) {
                        return "Password muss Sonderzeichen enhalten.";
                      }
                      if (!reLowerCase.hasMatch(value)) {
                        return "Password muss kleine Buchstaben enthalten.";
                      }
                      if (!reUppercase.hasMatch(value)) {
                        return "Password muss große Buchstaben enhalten.";
                      }
                      if (reDigits.hasMatch(value)) {
                        return "Password muss Zahlen enhalten.";
                      }
                      return null;
                    },
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () async {
                          await widget.auth.signInWithEmailAndPassword(
                            _emailCtrl.text,
                            _passwordCtrl.text,
                          );
                        },
                        child: const Text("Anmelden"),
                      ),
                      FilledButton(
                        onPressed: null,
                        child: const Row(
                          children: [
                            Icon(Icons.g_mobiledata),
                            Text("mit Google anmelden"),
                          ],
                        ),
                      ),
                    ],
                  ),
                  TextButton(
                    onPressed: () async {
                      dynamic result;
                      if (context.mounted) {
                        result = await Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) =>
                                RegisterPage(auth: widget.auth),
                          ),
                        );
                      }
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              result ?? "Benutzererstellung abgebrochen",
                            ),
                          ),
                        );
                      }
                    },
                    child: const Text("Registrieren"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
