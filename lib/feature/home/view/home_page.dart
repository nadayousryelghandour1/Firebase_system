import 'package:chat_app/core/resources/app_color.dart';
import 'package:chat_app/core/resources/app_text_style.dart';
import 'package:chat_app/feature/home/controller/home_cubit.dart';
import 'package:chat_app/feature/home/view/add_student.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit()..getStudentFomServer(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            "Students List",
            style: AppStyle.kTextStyle18.copyWith(
              fontSize: 34,
              
            ),
          ),
          actions: [
            Icon(Icons.person, size: 35, color: Colors.deepOrange,),
            SizedBox(width: 10,),
            Icon(Icons.notification_add ,size: 35,color: Colors.deepOrange,),
            SizedBox(width: 10,),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => AddStudent()),
            );
          },
          backgroundColor: AppColor.primeryColor,
          child: Text("+", style: AppStyle.kTextStyle18.copyWith(
            color: Colors.white,
            fontSize: 34
          )),
        ),
        backgroundColor: Colors.white,
        body: SafeArea(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              if (state is HomeFailure) {
                return Center(
                  child: Text(
                    "Error Loading Data",
                    style: TextStyle(color: Colors.red),
                  ),
                );
              } else if (state is GetStudentsSuccess) {
                return Padding(
                  padding: EdgeInsetsGeometry.symmetric(
                    vertical: 16,
                    horizontal: 24,
                  ),
                  child: ListView.builder(
                    itemCount: state.students.length,
                    itemBuilder: (context, int index) {
                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 10),
                        padding: EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(width: 3, color: const Color.fromARGB(93, 0, 0, 0),),
                        ),
                        child: Column(
                          spacing: 10,
                          children: [
                            Text("Student Card Info", style: AppStyle.kTextStyle18.copyWith(fontSize: 24 , color: Colors.deepOrange),),
                            ListTile(
                              title: Text('Student Name : ${state.students[index]['name']}', style: AppStyle.kTextStyle18,),
                              subtitle: Padding(
                                padding: const EdgeInsets.symmetric(vertical: 10),
                                child: Column(
                                  spacing: 5,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Student Grade : ${state.students[index]['grade']}', style: AppStyle.kTextStyle18),
                                    Text('Age : ${state.students[index]['age']}', style: AppStyle.kTextStyle18,)
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              }
        
              return Center(child: Text("Sorry..No State"));
            },
          ),
        ),
      ),
    );
  }
}
