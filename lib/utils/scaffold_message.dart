import 'package:flutter/material.dart';
import 'package:parkzoneadmin/main.dart';

void showMsg(String? msg,[bool isError=true]){
  scaffoldMessengerKey.currentState?.showSnackBar(
      SnackBar(
        content: Text(msg?? '',textAlign: TextAlign.center,),
        backgroundColor: isError? Colors.red: Colors.green,
      )
  );
}