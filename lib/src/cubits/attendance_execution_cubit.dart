import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/attendance_repository.dart';
import 'attendance_execution_state.dart';

class AttendanceExecutionCubit extends Cubit<AttendanceExecutionState> {
  final repository = attendance_repository();

  AttendanceExecutionCubit(this.repository) : super(AttendanceExecutionInitial());

  Future<void> finish({required int id, required String? imagePath, required String? notes}) async {
    emit(AttendanceExecutionLoading());

    try {
      await repository.finish_attendance(
        id: id,
        imagePath: imagePath,
        notes: notes,
      );

      emit(AttendanceExecutionFinished());
    } catch (e) {
      emit(AttendanceExecutionError(e.toString()));
    }
  }
}
