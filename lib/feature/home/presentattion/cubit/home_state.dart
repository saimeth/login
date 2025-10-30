part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

class Homeloading extends HomeState{}

class HomeSuccess extends HomeState{
  final UserInfo data;
  
  HomeSuccess({required this.data});

  @override
  List<Object> get props => [data];
}

class homefailure extends HomeState{
}