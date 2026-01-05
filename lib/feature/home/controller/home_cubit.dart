
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  //first take instance of firebase store as our cloud;
  final cloud = FirebaseFirestore.instance;

  //specify controller which will take data from user;
  final TextEditingController name = TextEditingController();
  final TextEditingController ageControl = TextEditingController();
  final TextEditingController gradeControl = TextEditingController();


  //add function
  Future<void> addStudentToServer() async {
    try {
      emit(HomeLoading());

  //put names in AppString
     await cloud.collection('students').add({
      'name' : name.text,
      'age' : ageControl.text,
      'grade' : gradeControl.text
     });

  //emit success state
     emit(StudentsAddSuccess());
    } on FirebaseException catch (e) {
  //catch firebase expection
      emit(HomeFailure(msg: e.message ?? ""));
    } catch (e) {
  //catch error
      emit(HomeFailure(msg: e.toString()));
    }
  }

  //add function
  Future<void> getStudentFomServer() async {
    try {
      emit(HomeLoading());

  //get data
    final response =  await cloud.collection('students').get();

  //emit success state
     emit(GetStudentsSuccess(students: response.docs));
    } on FirebaseException catch (e) {
  //catch firebase expection
      emit(HomeFailure(msg: e.message ?? ""));
    } catch (e) {
  //catch error
      emit(HomeFailure(msg: e.toString()));
    }
  }
}
