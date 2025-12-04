import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/attendance_repository.dart';
import 'attendance_list_state.dart';

class Attendance_list_cubit extends Cubit<AttendanceListState> {
final repository = attendance_repository();
  Attendance_list_cubit(this.repository) : super(AttendanceListInitial());

  Future<void> load({AttendanceFilter filter = AttendanceFilter.all}) async {
    emit(AttendanceListLoading());

    try {
      final list = await repository.getAll(filter: filter);
      emit(AttendanceListLoaded(items: list, filter: filter));
    } catch (e) {
      emit(AttendanceListError(e.toString()));
    }
  }

  Future<void> delete(int id) async {
    await repository.deleteLogical(id);
    await load();
  }

  Future<void> activate(int id) async {
    await repository.activate(id);
    await load();
  }
}