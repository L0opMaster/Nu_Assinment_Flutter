import 'package:flutter/material.dart';
import 'package:monkey_food_app/auth/login_screen.dart';
import 'package:monkey_food_app/auth/sign_up_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var media = MediaQuery.of(context).size;
    return Scaffold(
      body: SizedBox(
        height: media.height,
        width: media.width,
        child: Stack(
          children: [
            Image.asset(
              'assets/images/welcome_top_shape.png',
              width: media.width,
              height: media.height * 0.6,
              fit: BoxFit.cover,
            ),
            Positioned(
              top: media.height * 0.35,
              left: media.width * 0.25,
              child: Image.asset(
                'assets/images/app_logo.png',
                width: media.width * 0.5,
                height: media.width * 0.5,
              ),
            ),

            Positioned(
              top: media.height * 0.58,
              left: media.width * 0.1,
              child: SizedBox(
                width: media.width * 0.8,
                child: Text(
                  textAlign: TextAlign.center,
                  'Discover the best foods from over 1,000 restaurants and fast delivery to your doorstep',
                ),
              ),
            ),

            Positioned(
              top: media.height * 0.67,
              left: media.width * 0.1,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(media.width * 0.8, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => LoginScreen()),
                  );
                },
                label: Text('Login', style: TextStyle(fontSize: 17)),
              ),
            ),
            Positioned(
              top: media.height * 0.76,
              left: media.width * 0.1,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(media.width * 0.8, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignUpScreen()),
                  );
                },
                label: Text(
                  'Create An Account',
                  style: TextStyle(fontSize: 17),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
