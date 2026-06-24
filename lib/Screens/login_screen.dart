import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final Map<String, String> _registeredUsers = {};

  void _login() {
    final email = _emailController.text.trim().toLowerCase();
    final password = _passwordController.text;

    if (_registeredUsers.containsKey(email) && _registeredUsers[email] == password) {
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Invalid email or password")),
      );
    }
  }

  void _showSignUpDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Sign Up"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email")),
            TextField(controller: passwordController, obscureText: true, decoration: const InputDecoration(labelText: "Password")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              final email = emailController.text.trim().toLowerCase();
              final password = passwordController.text;

              final emailRegex = RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$");

              if (!emailRegex.hasMatch(email)) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Invalid email format")));
                return;
              }

              if (password.length < 8) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Password must be at least 8 characters long")));
                return;
              }

              if (_registeredUsers.containsKey(email)) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("User already exists")));
                return;
              }

              setState(() {
                _registeredUsers[email] = password;
              });

              Provider.of<AppStateManager>(context, listen: false).setUserName(name);

              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Account created successfully")));
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            child: const Text("Register"),
          ),
        ],
      ),
    );
  }

  void _showForgotPasswordDialog() {
    final emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Forgot Password"),
        content: TextField(
          controller: emailController,
          decoration: const InputDecoration(labelText: "Enter your email"),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final email = emailController.text.trim().toLowerCase();
              if (_registeredUsers.containsKey(email)) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Password: ${_registeredUsers[email]}")));
              } else {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Email not found")));
              }
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            child: const Text("Recover"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Icon(Icons.account_circle, size: 100, color: Colors.teal.shade800),
                const SizedBox(height: 16),
                Text("Welcome Back", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.teal.shade800)),
                const SizedBox(height: 32),
                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _login,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  child: const Text('Login'),
                ),
                const SizedBox(height: 12),
                TextButton(onPressed: _showForgotPasswordDialog, child: const Text('Forgot Password?')),
                TextButton(onPressed: _showSignUpDialog, child: const Text('Sign up')),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
