import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/registeration_provider.dart';
import '../widgets/custom_text_field.dart';
import 'login.dart';

class SignUpScreen extends StatelessWidget {
  final formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var registrationProviderObject = Provider.of<RegistrationProvider>(
      context,
      listen: false,
    );
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("Signup", style: TextStyle(fontSize: 24)),
      ),
      body: Form(
        key: formKey,
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              CustomTextFormField(
                controller: nameController,
                label: "User Name",
                suffixIcon: const Icon(Icons.person),
                textInputType: TextInputType.text,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                controller: phoneController,
                label: "Phone",
                suffixIcon: const Icon(Icons.phone),
                textInputType: TextInputType.number,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                controller: emailController,
                label: "Email",
                suffixIcon: const Icon(Icons.email),
                textInputType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 20),
              CustomTextFormField(
                controller: passwordController,
                label: "Password",
                suffixIcon: const Icon(Icons.lock),
                obscureText: true,
                textInputType: TextInputType.text,
              ),

              const SizedBox(height: 10),
              // Signup button
              TextButton(
                onPressed: () async {

                  if (formKey.currentState!.validate()) {

                    await registrationProviderObject.signUpDataProvider(
                      email: emailController.text,
                      password: passwordController.text,
                      name: nameController.text,
                      phone: phoneController.text,
                    );
                    bool isSignedUp = registrationProviderObject.registrationModel?.statusCode ?? false;
                    if (isSignedUp) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            registrationProviderObject.registrationModel!.message,
                          ),
                          backgroundColor: Colors.green,
                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginScreen()),
                      );
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            registrationProviderObject.registrationModel!.message,
                          ),
                          backgroundColor: Colors.red,
                        ),
                      );


                    }
                  }

                },
                child: const Text(
                  "Sign Up",
                  style: TextStyle(color: Colors.deepOrangeAccent),
                ),
              ),
              // Already have an account?
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account?"),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Return to login page
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                        color: Colors.deepOrangeAccent,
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
    );
  }
}
