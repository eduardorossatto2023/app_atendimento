import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/attendance.dart';
import '../repositories/attendance_repository.dart';
import 'attendance_form_state.dart';

class AttendanceFormCubit extends Cubit<AttendanceFormState> {
final repository = attendance_repository();

  AttendanceFormCubit(this.repository) : super(AttendanceFormInitial());

  Future<void> save(Attendance attendance) async {
    emit(AttendanceFormLoading());

    try {
      if (attendance.id == null) {
        await repository.insert(attendance);
      } else {
        await repository.update(attendance);
      }

      emit(AttendanceFormSaved());
    } catch (e) {
      emit(AttendanceFormError(e.toString()));
    }
  }
}
