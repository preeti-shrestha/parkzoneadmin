import 'package:flutter/material.dart';
import 'package:parkzoneadmin/features/auth/presentation/provider/my_auth_provider.dart';
import 'package:parkzoneadmin/utils/web_theme.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<MyAuthProvider>();
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
              padding: EdgeInsets.all(10),
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                border: Border.all(width: 1, color: scheme.outlineVariant),
                borderRadius: BorderRadius.circular(12),
                color: scheme.surfaceContainerLow,
              ),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 15,
                  children: [
                    Image.asset(
                      'assets/images/logo/halflogo.png',
                      height: 100,
                    ),
                    Text('Login', style: Theme.of(context).textTheme.headlineLarge),
                    TextFormField(
                      controller: email,
                      decoration: InputDecoration(
                          labelText: 'Email',
                          hintText: 'Enter Admin Email',
                        prefixIcon: Icon(Icons.account_circle_outlined),
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter email';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: password,
                      decoration: InputDecoration(
                        labelText: 'Password',
                          hintText: 'Enter Admin Password',
                        prefixIcon: Icon(Icons.lock_outline_rounded)
                      ),
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      obscureText: true,
                      obscuringCharacter: '*',
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter password';
                        }
                        return null;
                      },
                    ),
                    authProvider.loading
                        ? Center(child: CircularProgressIndicator())
                        : ElevatedButton(
                            onPressed: () async {
                              if (formKey.currentState!.validate()) {
                                await authProvider.adminLogin(
                                  email.text.trim(),
                                  password.text.trim(),
                                );
                              }
                            },
                            child: Text('Login'),
                          ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
