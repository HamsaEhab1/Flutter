import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/registeration_provider.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';
import 'sign_up.dart';

class LoginScreen extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var registrationProviderObject = Provider.of<RegistrationProvider>(
      context,
      listen: false,
    );
    return Scaffold(
      appBar: AppBar(title: const Text("Login"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 100,
                  child: Icon(
                    Icons.person_outline_sharp,
                    size: 150,
                    color: Colors.orangeAccent,
                  ),
                ),
                const SizedBox(height: 20),
                CustomTextFormField(
                  textInputType: TextInputType.emailAddress,
                  controller: emailController,
                  label: "Email",
                  prefixIcon: const Icon(Icons.email),
                ),
                const SizedBox(height: 20),
                CustomTextFormField(
                  textInputType: TextInputType.text,
                  obscureText: true,
                  controller: passwordController,
                  label: "Password",
                  prefixIcon: const Icon(Icons.password),
                ),
                const SizedBox(height: 50),
                ElevatedButton(
                  onPressed: () async {
                    if (formKey.currentState!.validate()) {
                      await registrationProviderObject.loginDataProvider(
                        email: emailController.text,
                        password: passwordController.text,
                      );

               bool isSignedIn = registrationProviderObject.registrationModel?.statusCode ?? false;
                    if (isSignedIn) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            registrationProviderObject.registrationModel!.message,
                          ),
                          backgroundColor: Colors.green,
                          duration: Duration(seconds: 2),

                        ),
                      );
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => HomePage()),
                      );
                    }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            registrationProviderObject.registrationModel!.message,
                          ),
                          backgroundColor: Colors.red,
                           duration: Duration(seconds: 2),
                          
                        ),
                      );


                    }


                    }
                    
                  },
                  child: const Text(
                    "Login",
                    style: TextStyle(color: Colors.deepOrange),
                  ),
                ),
                const SizedBox(height: 50),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account?"),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => SignUpScreen(),
                          ),
                        );
                      },
                      child: const Text(
                        "Register",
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
      ),
    );
  }
}
