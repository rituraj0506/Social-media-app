import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_media_app/features/auth/domain/entities/app_user.dart';
import 'package:social_media_app/features/auth/domain/repos/auth_repo.dart';
import 'package:flutter/foundation.dart';


class FirebaseAuthRepo implements AuthRepo{
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final FirebaseFirestore  firebaseFireStore = FirebaseFirestore.instance;

  @override
  Future<AppUser?>loginWithEmailPassword(String email, String password)async{
    try{
      UserCredential userCredential = await firebaseAuth.signInWithEmailAndPassword(email: email, password: password);
      // create user
      AppUser user= AppUser(uid: userCredential.user!.uid, email: email, name: '');

      // return user
      return user;
    }catch(e){
      throw Exception('Login Failed $e');
    }
  }

  // Future<AppUser?>registerWithEmailPassword(String name,String email, String password) async{
  //   try{
  //     UserCredential userCredential = await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
  //     // create user
  //     AppUser user= AppUser(uid: userCredential.user!.uid, email: email, name: name);
  //
  //     // save user data in FireStore
  //     // await firebaseFireStore.collection("users").doc(user.uid).set(user.toJson());
  //
  //     await firebaseFireStore
  //         .collection("users")
  //         .doc(user.uid)
  //         .set(user.toJson());
  //
  //     print("✅ User saved to Firestore: ${user.uid}");
  //
  //
  //     // return user
  //     return user;
  //   }catch(e){
  //     throw Exception('Registration Failed $e');
  //   }
  // }


  Future<AppUser?> registerWithEmailPassword(
      String name,
      String email,
      String password,
      ) async {
    try {
      UserCredential userCredential =
      await firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      AppUser user = AppUser(
        uid: userCredential.user!.uid,
        email: email,
        name: name,
      );

      await firebaseFireStore
          .collection("users")
          .doc(user.uid)
          .set(user.toJson());

      debugPrint("🔥 USER SAVED IN FIRESTORE: ${user.uid}");

      return user;
    } catch (e, s) {
      debugPrint("❌ FIRESTORE ERROR: $e");
      debugPrintStack(stackTrace: s);
      rethrow;
    }
  }



  Future<void>logout()async{
    await firebaseAuth.signOut();
  }

  // Future<AppUser?>getCurrentUser() async{
  //   // get current log user from firebase
  //   final firebaseUser = firebaseAuth.currentUser;
  //
  //   if(firebaseUser==null){
  //     return null;
  //   }
  //
  //   // user Exist
  //   return AppUser(uid: firebaseUser.uid, email: firebaseUser.email.toString(), name: '');
  //
  // }

  @override
  Future<AppUser?> getCurrentUser() async {
    final firebaseUser = firebaseAuth.currentUser;
    if (firebaseUser == null) return null;

    final doc = await firebaseFireStore
        .collection("users")
        .doc(firebaseUser.uid)
        .get();

    if (!doc.exists) return null;

    return AppUser.fromJson(doc.data()!);
  }


  
}

