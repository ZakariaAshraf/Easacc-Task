import 'package:easacc_flutter_task/services/firebase_services.dart';
import 'package:easacc_flutter_task/widgets/primary_button.dart';
import 'package:flutter/material.dart';

import 'setting_page.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    FirebaseServices services =FirebaseServices();

    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            PrimaryButton(
              onTap: () async{
                 try {
                   final user = await services.signInWithGoogle();
                   if (user != null) {
                     Navigator.pushReplacement(
                       context,
                       MaterialPageRoute(builder: (context) => SettingPage()),
                     );
                   } else {
                     ScaffoldMessenger.of(context).showSnackBar(
                       const SnackBar(content: Text("Login cancelled or failed")),
                     );
                   }
                 } on Exception catch (e) {
                   ScaffoldMessenger.of(context).showSnackBar(
                       SnackBar(content: Text("error: $e}"))
                   );
                 }
              },
              title: "Login With Google",
              color: Colors.grey,
            ),
          ],
        ),
      ),
    );
  }
}
