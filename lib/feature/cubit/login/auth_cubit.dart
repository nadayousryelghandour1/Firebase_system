
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  final firebase = FirebaseAuth.instance;
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  Future<void> signUp() async {
    
    try {
      emit(SignUpLoading());
      await firebase.createUserWithEmailAndPassword(
        email: email.text,
        password: password.text,
      );
      emit(SignUpSuccess());
    } on FirebaseException catch (e) {
      emit(SignUpFailure(msg: e.message ?? ""));
    } catch (e) {
      emit(SignUpFailure(msg: e.toString()));
    }
  }

  Future<void> logIn() async {
    try {
      emit(LoginLoading());
      await firebase.signInWithEmailAndPassword(
        email: email.text,
        password: password.text,
      );
      emit(LoginSuccess());
    } on FirebaseException catch (e) {
      emit(LoginFailure(msg: e.message ?? ""));
    } catch (e) {
      emit(LoginFailure(msg: e.toString()));
    }
  }

  Future<void> signInWithGoogle() async {
  try {
    final googleProvider = GoogleAuthProvider();

    await FirebaseAuth.instance.signInWithProvider(googleProvider);

    emit(SignUpSuccess());
  } on FirebaseAuthException catch (e) {
    emit(SignUpFailure(msg: e.message ?? "Firebase error"));
  } catch (e) {
    emit(SignUpFailure(msg: e.toString()));
  }
}

}
