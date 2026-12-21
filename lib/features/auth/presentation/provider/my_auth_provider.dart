import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:parkzoneadmin/features/auth/domain/entity/admin_entity.dart';
import 'package:parkzoneadmin/features/auth/domain/usecase/admin_login.dart';
import 'package:parkzoneadmin/features/auth/domain/usecase/admin_logout.dart';
import 'package:parkzoneadmin/features/auth/domain/usecase/get_current_admin.dart';
import 'package:parkzoneadmin/main.dart';
import 'package:parkzoneadmin/utils/navigation_service.dart';
import 'package:parkzoneadmin/utils/scaffold_message.dart';

class MyAuthProvider with ChangeNotifier{
  AdminLogin adminLoginUseCase;
  AdminLogout adminLogoutUseCase;
  GetCurrentAdmin getCurrentAdminUseCase;
  MyAuthProvider(this.adminLoginUseCase, this.adminLogoutUseCase, this.getCurrentAdminUseCase);
  AdminEntity? adminEntity;
  bool loading=false;
  bool initialized=false;
  Future<void> initializeAuth() async{
    try{
      adminEntity=await getCurrentAdminUseCase();
    }finally{
      initialized=true;
      notifyListeners();
    }
  }
  Future<void> adminLogin(String adminEmail,String adminPassword) async{
    try{
      loading=true;
      notifyListeners();
      adminEntity=await adminLoginUseCase(adminEmail,adminPassword);
      notifyListeners();
    }catch(e){
      showMsg(e.toString().replaceAll('Exception: ', ''),true);
    }finally{
      loading=false;
      notifyListeners();
    }
  }
  Future<void> signOut() async{
    try{
      loading=true;
      notifyListeners();
      await adminLogoutUseCase();
      adminEntity=null;
      notifyListeners();
      showMsg('Logout Success',false);
    }catch(e){
      showMsg(e.toString(),true);
    }finally{
      loading=false;
      notifyListeners();
    }
  }

}