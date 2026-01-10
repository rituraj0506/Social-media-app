import 'package:firebase_auth/firebase_auth.dart';
import 'package:social_media_app/features/auth/domain/entities/app_user.dart';
import 'package:social_media_app/features/auth/domain/repos/auth_repo.dart';

class FirebaseAuthRepo implements AuthRepo{
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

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

  Future<AppUser?>registerWithEmailPassword(String name,String email, String password) async{
    try{
      UserCredential userCredential = await firebaseAuth.createUserWithEmailAndPassword(email: email, password: password);
      // create user
      AppUser user= AppUser(uid: userCredential.user!.uid, email: email, name: name);
      // return user
      return user;
    }catch(e){
      throw Exception('Registration Failed $e');
    }
  }


  Future<void>logout()async{
    await firebaseAuth.signOut();
  }

  Future<AppUser?>getCurrentUser() async{
    // get current log user from firebase
    final firebaseUser = firebaseAuth.currentUser;

    if(firebaseUser==null){
      return null;
    }

    // user Exist
    return AppUser(uid: firebaseUser.uid, email: firebaseUser.email.toString(), name: '');

  }

  
}