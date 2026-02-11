import 'package:flutter/material.dart';
import 'contactuspage.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({Key? key}) : super(key: key);
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _emailErrorText;
  String? _passwordErrorText;

  void _submitLoginForm() {
    if (_formKey.currentState!.validate()) {
      final email = _emailController.text;
      final password = _passwordController.text;

      Navigator.pushNamed(context, '/home', arguments: {'email': email});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text('Ticketix'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                'web/icons/pbs1.png', // replace with your image file path
                height: 200.0,
                fit: BoxFit.cover,
              ),
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  errorText: _emailErrorText,
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() {
                      _emailErrorText = 'Please enter your email';
                    });
                    return '';
                  }
                  if (!value.contains('@')) {
                    setState(() {
                      _emailErrorText = 'Invalid email address';
                    });
                    return '';
                  }
                  setState(() {
                    _emailErrorText = null;
                  });
                  return null;
                },
              ),
              TextFormField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  errorText: _passwordErrorText,
                ),
                validator: (value) {
                  if (value!.isEmpty) {
                    setState(() {
                      _passwordErrorText = 'Please enter your password';
                    });
                    return '';
                  }
                  if (value.contains('.')) {
                    setState(() {
                      _passwordErrorText = 'Invalid email address or password';
                    });
                    return '';
                  }
                  setState(() {
                    _passwordErrorText = null;
                  });
                  return null;
                },
              ),
              SizedBox(height: 16.0),
              ElevatedButton(
                onPressed: _submitLoginForm,
                child: Text('Log In', style: TextStyle(color: Colors.white)),
                style: ButtonStyle(
                  backgroundColor:
                      MaterialStateProperty.all<Color>(Colors.pink),
                ),
              ),
              SizedBox(height: 16.0),
              TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/signup');
                  },
                  child: Text('Create an account',
                      style: TextStyle(color: Colors.pink))),
            ],
          ),
        ),
      ),
    );
  }
}
