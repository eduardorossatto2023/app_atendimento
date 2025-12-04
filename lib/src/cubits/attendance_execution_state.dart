abstract class AttendanceExecutionState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AttendanceExecutionInitial extends AttendanceExecutionState {}

class AttendanceExecutionLoading extends AttendanceExecutionState {}

class AttendanceExecutionFinished extends AttendanceExecutionState {}

class AttendanceExecutionError extends AttendanceExecutionState {
  final String message;
  AttendanceExecutionError(this.message);

  @override
  List<Object?> get props => [message];
}