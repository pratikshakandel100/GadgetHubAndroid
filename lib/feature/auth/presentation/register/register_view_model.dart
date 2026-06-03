import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gadget_hub/feature/auth/presentation/register/register_action.dart';
import 'package:gadget_hub/feature/auth/presentation/register/register_event.dart';
import 'package:gadget_hub/feature/auth/presentation/register/register_state.dart';



final registerViewModelProvider =
StateNotifierProvider<RegisterViewmodel, RegisterState>((ref) {
  return RegisterViewmodel();
});

class RegisterViewmodel extends StateNotifier<RegisterState>{
  RegisterViewmodel():super(RegisterState());

  final _event = StreamController<RegisterEvent>();
  Stream<RegisterEvent> get events =>_event.stream;


  void onAction(RegisterAction action){
    action.maybeWhen(
      onEmailChange: (value){
        state = state.copy(
            email: value,
            canRegister:
            value != null && value.isNotEmpty &&
                state.password.isNotEmpty
        );
      },
      onPasswordChange: (value){
        state = state.copy(
            password: value,
            canRegister:
            value != null && value.isNotEmpty &&
                state.email.isNotEmpty
        );
      },
      onRegisterClick: () async{
        await _register();
      },
      // We don't need this branch because its just navigating to another screen so we ignore it and can be handle by screen
      // onLoginClick: onLoginClick,
      onTogglePasswordVisibility: (){
        state = state.copy(
            isPasswordVisible: !state.isPasswordVisible
        );
      },
      orElse: () {},
    );
  }

  Future<void> _register() async{
    state = state.copy(isRegistering: true);

    await Future.delayed(Duration(seconds: 5));
    state = state.copy(isRegistering: false);
  }


}