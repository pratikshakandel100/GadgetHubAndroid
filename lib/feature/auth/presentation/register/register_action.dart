import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_action.freezed.dart';

@freezed
abstract class RegisterAction with _$RegisterAction{
  const factory RegisterAction.onFullNameChange(String? value) = OnFullNameChange;
  const  factory RegisterAction.onPhoneNumberChange(String? value) = OnPhoneNumberChange;
  const  factory RegisterAction.onEmailChange(String? value) = OnEmailChange;
  const factory RegisterAction.onPasswordChange(String? value) = OnPasswordChange;
  const factory RegisterAction.onRegisterClick() = OnRegisterClick;
  const factory RegisterAction.onLoginClick() = OnLoginClick;
  const factory RegisterAction.onTogglePasswordVisibility() = OnTogglePasswordVisibility;
}