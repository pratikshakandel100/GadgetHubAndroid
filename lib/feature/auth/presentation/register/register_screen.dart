import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gadget_hub/core/design_system/component/gh_textfield.dart';
import 'package:gadget_hub/feature/auth/presentation/register/register_action.dart';
import 'package:gadget_hub/feature/auth/presentation/register/register_view_model.dart';

import '../../../../core/design_system/component/gh_password_textfield.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();

  final primary = const Color(0xFF0F172A);

  final fullNameController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;



  InputDecoration buildInput(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: primary),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 14),
      labelStyle: TextStyle(color: primary),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: primary.withOpacity(0.25)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: primary, width: 1.5),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = ref.read(registerViewModelProvider.notifier);
    final state = ref.watch(registerViewModelProvider);

    void onAction(RegisterAction action) {
      vm.onAction(action);
    }


    // final authState = ref.watch(authViewModelProvider);
    // //lister for authState changes
    // //ref.read
    // //ref.watch
    // ref.listen<AuthState>(authViewModelProvider, (previous, next) {
    //   if (next.status == AuthStatus.error) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(
    //         content: Text(next.errorMessage ?? 'Registration Failed'),
    //         backgroundColor: Colors.red,
    //       ),
    //     );
    //   } else if (next.status == AuthStatus.registered) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       const SnackBar(
    //         content: Text('Registration Successful'),
    //         backgroundColor: Colors.green,
    //       ),
    //     );
    //   }
    // });


    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: Icon(Icons.arrow_back_ios_new, color: primary),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Get Started with",
                  style: TextStyle(fontSize: 18, color: Colors.black54),
                ),

                const SizedBox(height: 4),

                Text(
                  "GadgetHub",
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: primary,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Create your account and start your journey.",
                  style: TextStyle(color: Colors.black54),
                ),

                const SizedBox(height: 30),

                GhTextField(
                    title: "Full Name",
                    placeholder: "John Doe",
                    icon: Icons.person,
                    onChanged: (value){
                      onAction(RegisterAction.onFullNameChange(value));
                    },
                  isError: state.fullNameError != null,
                  supportingText: state.fullNameError ?? "Please enter your full name",
                  isValid: state.isFullNameValid,
                ),
                const SizedBox(height: 12),
                GhTextField(
                  title: "Phone Number",
                  placeholder: "970000000",
                  icon: Icons.phone,
                  onChanged: (value){
                    onAction(RegisterAction.onPhoneNumberChange(value));
                  },
                  isError: state.phoneNumberError!= null,
                  supportingText: state.phoneNumberError ?? "Please enter your full name",
                  isValid: state.isPhoneNumberValid,
                ),
                const SizedBox(height: 12),
                GhTextField(
                  title: "Email",
                  placeholder: "email@example.com",
                  icon: Icons.email,
                  onChanged: (value){
                    onAction(RegisterAction.onEmailChange(value));
                  },
                  isError: state.emailError != null,
                  supportingText: state.emailError ?? "Please enter your full name",
                  isValid: state.isEmailValid,
                ),
                const SizedBox(height: 12),
                GhPasswordTextField(
                  title: "Password",
                  placeholder: "password123",
                  icon: Icons.password,
                  onChanged: (value){
                    onAction(RegisterAction.onPasswordChange(value));
                  },
                  onToggleVisibilityClick: (){
                    onAction(RegisterAction.onTogglePasswordVisibility());
                  },
                  isPasswordVisible: state.isPasswordVisible,
                  isError: state.passwordError != null,
                  supportingText: state.passwordError ?? "Password must be 6+ chars, 1 uppercase, 1 special character",
                  isValid: state.isPasswordValid,
                ),



                const SizedBox(height: 28),

                // REGISTER BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Account Created")),
                        );
                      }
                    },
                    child: const Text(
                      "Create Account",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // OR
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text("OR", style: TextStyle(color: primary)),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 16),

                // EMAIL OPTION
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.white,
                    side: BorderSide(color: primary),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: () {},
                  icon: Icon(Icons.email_outlined, color: primary),
                  label: Text(
                    "Register with Email",
                    style: TextStyle(color: primary),
                  ),
                ),

                const SizedBox(height: 20),

                // LOGIN
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have account? ",
                      style: TextStyle(color: Colors.black54),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Text(
                        "Login",
                        style: TextStyle(
                          color: primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
