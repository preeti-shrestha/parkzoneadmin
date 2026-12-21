import 'package:parkzoneadmin/main.dart';
import 'package:go_router/go_router.dart';

class NavigationService{
  static void go(String path){
    navigatorKey.currentState!.context.go(path);
  }
}