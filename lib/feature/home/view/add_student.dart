import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:chat_app/core/resources/app_color.dart';
import 'package:chat_app/core/resources/app_field.dart';
import 'package:chat_app/core/resources/app_text_style.dart';
import 'package:chat_app/core/resources/snack_bar.dart';
import 'package:chat_app/feature/home/controller/home_cubit.dart';
import 'package:chat_app/feature/home/view/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddStudent extends StatelessWidget {
  const AddStudent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: Stack(
        children: [
          SizedBox(
            height: double.infinity,
            child: Image.asset("assets/image/background.png", fit: BoxFit.fill,)),
          Align(
            alignment: Alignment.center,
            child: Container(
              // height: 500,
              margin: EdgeInsets.symmetric(horizontal: 16,vertical: 80),
              decoration: BoxDecoration(
                 borderRadius: BorderRadius.circular(60),
              ),
              child: ClipRRect(
                 borderRadius: BorderRadius.circular(60),
                child: Scaffold(
                  backgroundColor: Colors.white,
                  body: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 24,
                      ),
                      child: BlocConsumer<HomeCubit, HomeState>(
                        listener: (context, state) {
                          if (state is HomeFailure) {
                            showMySnackBar(
                              msg: state.msg,
                              type: AnimatedSnackBarType.error,
                              context: context,
                            );
                          } else if (state is StudentsAddSuccess) {
                            showMySnackBar(
                              msg: "Student Created Successfuly",
                              type: AnimatedSnackBarType.success,
                              context: context,
                            );
                          }
                        },
                        builder: (context, state) {
                          final cubit = context.read<HomeCubit>();
                                        
                          return Column(
                            children: [
                              Text(
                                "Welcome",
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              AppField(
                                title: "User Name",
                                hint: 'Please Enter Your Name',
                                controller: cubit.name,
                              ),
                              SizedBox(height: 16),
                              AppField(
                                title: "Age",
                                hint: "Please Enter Your Age",
                                controller: cubit.ageControl,
                              ),
                              SizedBox(height: 16),
                              AppField(
                                title: "Grade",
                                hint: "Please Enter Your Grade",
                                controller: cubit.gradeControl,
                              ),
                              SizedBox(height: 24),
                              ElevatedButton(
                                onPressed: () async {
                                  cubit.addStudentToServer();
                                  await Future.delayed(Duration(seconds: 3));
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (context) => HomePage(),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColor.primeryColor
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  child: Text(
                                    "Add Student",
                                    style: AppStyle.kTextStyle18.copyWith(
                                      color: Colors.white,
                                      fontSize: 24
                                    ),
                                  ),
                                ),
                              ),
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
