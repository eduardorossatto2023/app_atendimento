import 'package:equatable/equatable.dart';
import '../models/attendance.dart';

enum AttendanceFilter { all, active, inProgress, finished }

abstract class AttendanceListState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AttendanceListInitial extends AttendanceListState {}

class AttendanceListLoading extends AttendanceListState {}

class AttendanceListLoaded extends AttendanceListState {
  final List<Attendance> items;
  final AttendanceFilter filter;

  AttendanceListLoaded({required this.items, required this.filter});

  @override
  List<Object?> get props => [items, filter];
}

class AttendanceListError extends AttendanceListState {
  final String message;
  AttendanceListError(this.message);

  @override
  List<Object?> get props => [message];
}