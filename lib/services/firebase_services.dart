import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart' ;

class FirebaseServices {
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      const String webClientId = "697739274394-rv62dp54e7sh1i3mfc45i5qttiqsio0n.apps.googleusercontent.com";

      await googleSignIn.initialize(
        serverClientId: webClientId,
      );

      final GoogleSignInAccount googleUser = await googleSignIn.authenticate();

      final GoogleSignInAuthentication googleAuth = googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        idToken: googleAuth.idToken,
      );

      return await FirebaseAuth.instance.signInWithCredential(credential);

    } catch (e) {
      if (kDebugMode) {
        print("Error signing in with Google: $e");
      }
      return null;
    }
  }
}
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:google_sign_in/google_sign_in.dart' as googleProvider;
//
// class FirebaseServices {
//   Future<UserCredential?> signInWithGoogle() async {
//     try {
//       final googleProvider.GoogleSignIn googleSignIn = googleProvider.GoogleSignIn.instance;
//
//       // FIX: Explicitly pass the Web Client ID here
//       // (Use the ID you copied from Firebase Console)
//       const String webClientId = "697739274394-rv62dp54e7sh1i3mfc45i5qttiqsio0n.apps.googleusercontent.com";
//
//       await googleSignIn.initialize(
//         serverClientId: webClientId,
//       );
//
//       // Trigger the authentication flow
//       final googleProvider.GoogleSignInAccount? googleUser = await googleSignIn.authenticate();
//
//       // Obtain the auth details
//       final googleProvider.GoogleSignInAuthentication googleAuth = await googleUser!.authentication;
//
//       // Create a new credential
//       final credential = GoogleAuthProvider.credential(
//         accessToken: null,
//         idToken: googleAuth.idToken,
//       );
//
//       // Sign in to Firebase
//       return await FirebaseAuth.instance.signInWithCredential(credential);
//
//     } catch (e) {
//       print("Error signing in with Google: $e");
//       return null;
//     }
//   }
// }