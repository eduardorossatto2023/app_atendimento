abstract class AttendanceFormState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AttendanceFormInitial extends AttendanceFormState {}

class AttendanceFormLoading extends AttendanceFormState {}

class AttendanceFormSaved extends AttendanceFormState {}

class AttendanceFormError extends AttendanceFormState {
  final String message;
  AttendanceFormError(this.message);

  @override
  List<Object?> get props => [message];
}