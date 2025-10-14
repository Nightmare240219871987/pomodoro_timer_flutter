import 'package:flutter/material.dart';
import 'package:pomodoro_timer_flutter/src/data/auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/database_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firebase_auth_repository.dart';
import 'package:pomodoro_timer_flutter/src/data/firestore_repository.dart';
import 'package:pomodoro_timer_flutter/src/features/login_page/presentation/register_page.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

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

  bool ruledEmail = false;
  bool ruledPassword = false;

  @override
  Widget build(BuildContext context) {
    final AuthRepository auth = context.read<FirebaseAuthRepository>();
    final DatabaseRepository db = context.read<FirestoreRepository>();
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Form(
                key: _formKey,
                child: Column(
                  spacing: 8,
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
                      onChanged: (value) => _formKey.currentState!.validate(),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Das Feld muss befüllt werden.";
                        }
                        if (!reEmail.hasMatch(value)) {
                          return "Es muss eine gültige E-Mail Adresse eingegeben werden.";
                        }
                        setState(() {
                          ruledEmail = true;
                        });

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
                      onChanged: (value) => _formKey.currentState!.validate(),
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
                        setState(() {
                          ruledPassword = true;
                        });

                        return null;
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        ElevatedButton(
                          onPressed: !ruledEmail && !ruledPassword == true
                              ? null
                              : () async {
                                  try {
                                    await auth.signInWithEmailAndPassword(
                                      _emailCtrl.text,
                                      _passwordCtrl.text,
                                    );
                                    await db.getTasks();
                                  } catch (e) {
                                    if (context.mounted) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "Login fehlgeschlagen.",
                                          ),
                                        ),
                                      );
                                    }
                                  }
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
                              builder: (context) => RegisterPage(),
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
      ),
    );
  }
}
