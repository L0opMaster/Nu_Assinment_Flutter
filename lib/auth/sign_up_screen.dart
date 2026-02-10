import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:monkey_food_app/auth/login_screen.dart';
import 'package:monkey_food_app/main_tapview/main_tapview.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>();

  final email = TextEditingController();
  final username = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();
  final password = TextEditingController();
  final confirmPassword = TextEditingController();

  bool isPasswordVisible = true;
  bool isConfirmVisible = true;

  @override
  void dispose() {
    email.dispose();
    username.dispose();
    phone.dispose();
    address.dispose();
    password.dispose();
    confirmPassword.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Text(
                  'Sign Up',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                const Text('Add your detail to Sign Up'),
                const SizedBox(height: 30),

                _buildEmail(),
                const SizedBox(height: 15),
                _buildUsername(),
                const SizedBox(height: 15),
                _buildPhone(),
                const SizedBox(height: 15),
                _buildAddress(),
                const SizedBox(height: 15),
                _buildPassword(),
                const SizedBox(height: 15),
                _buildConfirmPassword(),
                const SizedBox(height: 25),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(media.width * 0.8, 55),
                  ),
                  onPressed: _submitForm,
                  child: const Text('Sign Up', style: TextStyle(fontSize: 17)),
                ),

                const SizedBox(height: 20),
                TextButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  ),
                  child: const Text('Already have an Account? Login'),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MainTapbar()),
      );
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Form Submitted Successfully')),
      );
    }
  }

  Widget _buildEmail() => TextFormField(
    controller: email,
    validator: (value) {
      if (value == null || value.isEmpty) return 'Email is Required';
      if (!EmailValidator.validate(value)) return 'Invalid Email Format';
      return null;
    },
    keyboardType: TextInputType.emailAddress,
    decoration: _inputDecoration('Email', Icons.email),
  );

  Widget _buildUsername() => TextFormField(
    controller: username,
    validator: (value) =>
        value == null || value.isEmpty ? 'Username is Required' : null,
    decoration: _inputDecoration('Username', Icons.person),
  );

  Widget _buildPhone() => TextFormField(
    controller: phone,
    validator: (value) {
      if (value == null || value.isEmpty) return 'Phone number is Required';
      if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
        return 'Phone number must contain digits only';
      }
      return null;
    },
    keyboardType: TextInputType.number,
    decoration: _inputDecoration('Phone Number', Icons.phone),
  );

  Widget _buildAddress() => TextFormField(
    controller: address,
    validator: (value) =>
        value == null || value.isEmpty ? 'Address is Required' : null,
    decoration: _inputDecoration('Address', Icons.location_on),
  );

  Widget _buildPassword() => TextFormField(
    controller: password,
    obscureText: isPasswordVisible,
    validator: (value) {
      if (value == null || value.isEmpty) return 'Password is Required';
      if (value.length < 6) return 'Password must be at least 6 characters';
      return null;
    },
    decoration: _inputDecoration('Password', Icons.lock).copyWith(
      suffixIcon: IconButton(
        onPressed: () => setState(() => isPasswordVisible = !isPasswordVisible),
        icon: Icon(isPasswordVisible ? Icons.visibility_off : Icons.visibility),
      ),
    ),
  );

  Widget _buildConfirmPassword() => TextFormField(
    controller: confirmPassword,
    obscureText: isConfirmVisible,
    validator: (value) {
      if (value == null || value.isEmpty) {
        return 'Confirm Password is Required';
      }
      if (value != password.text) return 'Passwords do not match';
      return null;
    },
    decoration: _inputDecoration('Confirm Password', Icons.password).copyWith(
      suffixIcon: IconButton(
        onPressed: () => setState(() => isConfirmVisible = !isConfirmVisible),
        icon: Icon(isConfirmVisible ? Icons.visibility_off : Icons.visibility),
      ),
    ),
  );

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      prefixIcon: Icon(icon),
      labelText: label,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    );
  }
}
