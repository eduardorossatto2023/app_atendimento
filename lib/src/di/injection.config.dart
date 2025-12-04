// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:app_atendimentos/src/data/attendance_dao.dart' as _i833;
import 'package:app_atendimentos/src/di/modules.dart' as _i114;
import 'package:app_atendimentos/src/repositories/attendance_repository.dart'
    as _i85;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i833.AttendanceDao>(() => registerModule.attendanceDao);
    gh.lazySingleton<_i85.AttendanceRepository>(
      () => registerModule.attendanceRepository(gh<_i833.AttendanceDao>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i114.RegisterModule {}
