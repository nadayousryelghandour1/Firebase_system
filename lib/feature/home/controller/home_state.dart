part of 'home_cubit.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}
class HomeLoading extends HomeState {}
class HomeFailure extends HomeState {
  final String msg;
  HomeFailure({required this.msg});
}
class StudentsAddSuccess extends HomeState {}
class GetStudentsSuccess extends HomeState {
  final List<QueryDocumentSnapshot>students;
  GetStudentsSuccess({required this.students});
}