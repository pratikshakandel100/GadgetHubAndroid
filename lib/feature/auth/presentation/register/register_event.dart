sealed class RegisterEvent {}

class RegisterError extends RegisterEvent{
  final String message;
  RegisterError(this.message);

}

class RegistrationSuccess extends RegisterEvent{}