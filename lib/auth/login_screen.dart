import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:monkey_food_app/auth/sign_up_screen.dart';
import 'package:monkey_food_app/main_tapview/main_tapview.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final textEmail = TextEditingController();
  final textPassword = TextEditingController();

  // @override
  // void initState() {
  //   textEmail;
  //   textPassword;
  //   super.initState();
  // }

  @override
  void dispose() {
    textEmail.dispose();
    textPassword.dispose();
    super.dispose();
  }

  bool isVisible = true;
  bool isInvalid = false;
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15.0),
        child: Center(
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                SizedBox(height: media.height * 0.08),
                Text(
                  'Login',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                Text('Add your detial to login'),
                SizedBox(height: 30),
                _buildTextEmail(),
                SizedBox(height: 30),
                _buildTextPassword(),
                if (isInvalid) SizedBox(height: 20),
                if (isInvalid)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [_buildValidEmailOrPawword()],
                  ),
                SizedBox(height: 20),
                _buidSubmitBottom(media),
                SizedBox(height: 20),
                Text('Forget your password'),
                SizedBox(height: 20),
                Text('Or Login with'),
                SizedBox(height: 20),
                _buildLoginFacebook(media),
                SizedBox(height: 20),
                _buildLoginGmail(media),

                SizedBox(height: 40),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SignUpScreen()),
                    );
                  },
                  child: Text('Don\'t have an Account ?  Sign up'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginFacebook(Size media) {
    return Container(
      width: media.width * 0.8,
      height: 60,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.facebook, color: Colors.white, size: 25),
          SizedBox(width: 15),
          Text(
            'Login with Facebook',
            style: TextStyle(color: Colors.white, fontSize: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginGmail(Size media) {
    return Container(
      width: media.width * 0.8,
      height: 60,
      decoration: BoxDecoration(
        color: const Color(0xFFFC702F),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset('assets/images/google_logo.png', width: 25, height: 25),
          SizedBox(width: 15),
          Text(
            'Login with Google',
            style: TextStyle(color: Colors.white, fontSize: 15),
          ),
        ],
      ),
    );
  }

  ElevatedButton _buidSubmitBottom(Size media) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(fixedSize: Size(media.width * 0.8, 60)),
      onPressed: () {
        if (_formKey.currentState!.validate()) {
          print('valid');
          if (textEmail.text == 'admin@com.com' &&
              textPassword.text == '12345678') {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => MainTapbar()),
            );
            print('Welcome');
          } else {
            setState(() {
              isInvalid = !isInvalid;
            });

            _buildValidEmailOrPawword();
            print('here');
          }
        }
      },
      child: Text(
        'Login',
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildTextEmail() {
    return TextFormField(
      controller: textEmail,
      validator: (String? email) {
        if (email!.isEmpty) {
          return 'Email is Required';
        }
        if (EmailValidator.validate(email) == false) {
          return 'Email format is incorrect';
        }
        return null;
      },
      keyboardType: TextInputType.emailAddress,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.email),
        hintText: 'Email',
        label: Text('Email'),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Widget _buildTextPassword() {
    return TextFormField(
      controller: textPassword,
      validator: (String? password) {
        if (password!.isEmpty) {
          return 'Password is requried';
        }
        return null;
      },
      obscureText: isVisible,
      keyboardType: TextInputType.text,
      textInputAction: TextInputAction.next,
      decoration: InputDecoration(
        prefixIcon: Icon(Icons.lock_sharp),
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              isVisible = !isVisible;
            });
          },
          icon: Icon(isVisible ? Icons.visibility_off : Icons.visibility),
        ),
        hintText: 'Password',
        label: Text('Password'),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Text _buildValidEmailOrPawword() {
    return Text('Invalid Email or Password, Please try again.');
  }
}
