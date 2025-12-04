
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../data/attendance_dao.dart';
import '../repositories/flutter_atendances_repository.dart';
import '../cubits/attendance_list_cubit.dart';
import '../cubits/attendance_form_cubit.dart';
import '../cubits/attendance_execution_cubit.dart';

final get_it = GetIt.instance;

@injectableInit
Future<void> configure_dependencies() async {
  // DAO
  get_it.registerLazySingleton<attendance_dao>(() => attendance_dao());

  // Repository
  get_it.registerLazySingleton<IAttendanceRepository>(
      () => attendance_repository(get_it<AttendanceDao>()));

  // Cubits
  get_it.registerFactory(() => Attendance_list_cubit(get_it<i_attendance_repository>()));
  get_it.registerFactory(() => AttendanceFormCubit(get_it<i_attendance_repository>()));
  get_it.registerFactory(() => AttendanceExecutionCubit(get_it<i_attendance_repository>()));
}