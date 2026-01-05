import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:chat_app/core/resources/app_color.dart';
import 'package:chat_app/core/resources/app_field.dart';
import 'package:chat_app/core/resources/snack_bar.dart';
import 'package:chat_app/feature/cubit/login/auth_cubit.dart';
import 'package:chat_app/feature/home/view/home_page.dart';
import 'package:chat_app/feature/login/view.dart';
import 'package:chat_app/feature/widget/custom_password.dart';
import 'package:chat_app/feature/widget/page_bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUp extends StatelessWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context) {
        final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Stack(
        children: [
          Image.asset("assets/image/background.png"),
          Align(
            alignment: Alignment.bottomRight,
            child: SizedBox(
              height: 750,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(100)
                  ),
                
                child: Scaffold(
                  backgroundColor: Colors.white,
                  body: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                      child: BlocConsumer<AuthCubit, AuthState>(
                        listener: (context, state) {
                          if (state is SignUpFailure) {
                            showMySnackBar(
                              msg: state.msg,
                              type: AnimatedSnackBarType.error,
                              context: context,
                            );
                          } else if (state is SignUpSuccess) {
                            showMySnackBar(
                              msg: "Account Created Successfuly",
                              type: AnimatedSnackBarType.success,
                              context: context,
                            );
                             Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => HomePage(),
                              ),
                            );
                          }
                        },
                        builder: (context, state) {
                          final cubit = context.read<AuthCubit>();
                                      
                          return Column(
                            children: [
                              Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.primeryColor
                                ),
                              ),
                              Form(
                                key: formKey,
                                child: Column(
                                  children: [
                                    AppField(
                                      title: "User Email",
                                      hint: 'Please Enter Your email',
                                      controller: cubit.email,
                                    ),
                                    SizedBox(height: 16),
                                    CustomPassword(
                                      title: "Password",
                                      hint: "Please Enter Your Password",
                                      controller: cubit.password,
                                    ),
                                    SizedBox(height: 24),
                                    ElevatedButton(
                                      onPressed: () {
                                        if (formKey.currentState!
                                            .validate()) {
                                          cubit.signUp();
                                        }
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: AppColor.primeryColor,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 24,
                                          vertical: 10,
                                        ),
                                        child: Text(
                                          "Sign Up",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 24,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 24),
                              SizedBox(height: 16,),
                             PageBottom(question: "Have Account ?", answer: "Login", navigator: (){
                              Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>Login()));
                             }),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
