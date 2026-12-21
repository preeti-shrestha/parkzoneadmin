import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:parkzoneadmin/features/auth/data/model/admin_model.dart';

class AuthSource {

  FirebaseAuth auth=FirebaseAuth.instance;
  FirebaseFirestore db=FirebaseFirestore.instance;

  Future<AdminModel?> adminLogin(String adminEmail, String adminPassword)async{
    try{
      UserCredential credential=await auth.signInWithEmailAndPassword(
          email: adminEmail,
          password: adminPassword
      );
      DocumentSnapshot admin=await db.collection('admins').doc(credential.user?.uid).get();
      if(!admin.exists){
        throw Exception('User Not Found');
      }
      return AdminModel.fromJson(admin.data() as Map<String,dynamic>);
    }on FirebaseAuthException catch(e){
      if(e.code=='user-not-found'){
        throw Exception('Account not found');
      }
      if(e.code=='wrong-password'){
        throw Exception('Wrong password');
      }
      throw Exception(
        e.message??'Login failed',
      );
    }catch(e){
      throw Exception(
          e.toString()
      );
    }
  }

  Future<void> signOut() async{
    await auth.signOut();
  }

  Future<AdminModel?> getCurrentAdmin() async{
    final user=auth.currentUser;
    if(user==null) return null;
    final admin=await db.collection('admins').doc(user.uid).get();
    if(!admin.exists){
      await auth.signOut();
      return null;
    }
    return AdminModel.fromJson(
      admin.data() as Map<String,dynamic>
    );
  }
}