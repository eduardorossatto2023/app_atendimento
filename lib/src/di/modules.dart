import 'package:injectable/injectable.dart';
import '../data/attendance_dao.dart';
import '../repositories/attendance_repository.dart';


@module
abstract class RegisterModule {
@lazySingleton
AttendanceDao get attendanceDao => AttendanceDao();


@lazySingleton
AttendanceRepository attendanceRepository(AttendanceDao dao) => AttendanceRepository(dao);
}