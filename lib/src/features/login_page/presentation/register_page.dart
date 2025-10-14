import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firebase_auth_repository.dart';
import 'package:provider/provider.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _passwordCtrl = TextEditingController();
  final TextEditingController _passwordReplyCtrl = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final RegExp reEmail = RegExp(r".*@.*\..*");
  final RegExp reSign = RegExp(r"[!@#\$%^&*()]");
  final RegExp reLowerCase = RegExp(r"[a-z]");
  final RegExp reUppercase = RegExp(r"[A-Z]");
  final RegExp reDigits = RegExp(r"\d");

  @override
  Widget build(BuildContext context) {
    final AuthRepository auth = context.read<FirebaseAuthRepository>();
    return Scaffold(
      appBar: AppBar(title: Text("Registrierung")),
      body: SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Registrieren"),
            Form(
              key: _formKey,
              child: Column(
                spacing: 8,
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "E-Mail",
                      hintText: "Geben sie eine E-Mail ein.",
                    ),
                    controller: _emailCtrl,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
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
                    obscureText: true,
                    controller: _passwordCtrl,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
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
                      if (!reDigits.hasMatch(value)) {
                        return "Password muss Zahlen enhalten.";
                      }
                      if (_passwordCtrl.text != _passwordReplyCtrl.text) {
                        return "die Passwörter stimmen nicht überein.";
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: "Passwort wiederholen",
                      hintText: "Geben sie das Passwort erneut ein.",
                    ),
                    obscureText: true,
                    controller: _passwordReplyCtrl,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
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
                      if (!reDigits.hasMatch(value)) {
                        return "Password muss Zahlen enhalten.";
                      }
                      if (_passwordCtrl.text != _passwordReplyCtrl.text) {
                        return "die Passwörter stimmen nicht überein.";
                      }
                      return null;
                    },
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      await auth.createUserWithEmailAndPassword(
                        _emailCtrl.text,
                        _passwordCtrl.text,
                      );
                      if (context.mounted) {
                        if (Navigator.canPop(context)) {
                          Navigator.of(context).pop("Benutzer wurde angelegt.");
                        }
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
