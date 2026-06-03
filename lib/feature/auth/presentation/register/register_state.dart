class RegisterState {
  final String fullName;
  final String? fullNameError;
  final bool isFullNameValid;
  final String phoneNumber;
  final String? phoneNumberError;
  final bool isPhoneNumberValid;
  final String email;
  final String? emailError;
  final bool isEmailValid;
  final String password;
  final String? passwordError;
  final bool isPasswordValid;
  final bool isRegistering;
  final String registrationError;
  final bool canRegister;
  final bool isPasswordVisible;

  RegisterState({
    this.fullName = "",
    this.fullNameError,
    this.isFullNameValid = false,
    this.phoneNumber = "",
    this.phoneNumberError,
    this.isPhoneNumberValid = false,
    this.email = "apple@gmail.com",
    this.emailError,
    this.isEmailValid = true,
    this.password = "",
    this.passwordError,
    this.isPasswordValid = false,
    this.isRegistering = false,
    this.registrationError = "",
    this.canRegister = false,
    this.isPasswordVisible = false,
  });

  RegisterState copy({
    String? fullName,
    String? fullNameError,
    bool? isFullNameValid,
    String? phoneNumber,
    String? phoneNumberError,
    bool? isPhoneNumberValid,
    String? email,
    String? emailError,
    bool? isEmailValid,
    String? password,
    String? passwordError,
    bool? isPasswordValid,
    bool? isRegistering,
    String? registrationError,
    bool? canRegister,
    bool? isPasswordVisible,
  }) {
    return RegisterState(
      fullName: fullName ?? this.fullName,
      fullNameError: fullNameError ?? this.fullNameError,
      isFullNameValid: isFullNameValid ?? this.isFullNameValid,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      phoneNumberError: phoneNumberError ?? this.phoneNumberError,
      isPhoneNumberValid: isPhoneNumberValid ?? this.isPhoneNumberValid,
      email: email ?? this.email,
      emailError: emailError ?? this.emailError,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      password: password ?? this.password,
      passwordError: passwordError ?? this.passwordError,
      isPasswordValid: isPasswordValid ?? this.isPasswordValid,
      isRegistering: isRegistering ?? this.isRegistering,
      registrationError: registrationError ?? this.registrationError,
      canRegister: canRegister ?? this.canRegister,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
    );
  }
}