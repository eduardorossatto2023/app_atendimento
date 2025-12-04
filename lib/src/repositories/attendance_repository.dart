import '../models/attendance.dart';
import '../data/attendance_dao.dart';

abstract class i_attendance_repository {
  Future<List<attendance>> get_all({AttendanceFilter filter});
  Future<attendance?> get_by_id(int id);
  Future<int> insert(attendance model);
  Future<int> update(attendance model);
  Future<void> delete_logical(int id);
  Future<void> activate(int id);
  Future<void> finish_attendance({required int id, String? image_path, String? notes});
}

class attendance_repository implements i_attendance_repository {
  final attendance_dao dao;

  attendance_repository(this.dao);

  @override
  Future<List<attendance>> get_all({AttendanceFilter filter = AttendanceFilter.all}) async {
    final list = await dao.get_all();

    switch (filter) {
      case AttendanceFilter.active:
        return list.where((e) => e.status == 0).to_list();
      case AttendanceFilter.inProgress:
        return list.where((e) => e.status == 1).to_list();
      case AttendanceFilter.finished:
        return list.where((e) => e.status == 2).to_list();
      case AttendanceFilter.all:
      default:
        return list;
    }
  }

  @override
  Future<attendance?> get_by_id(int id) => dao.get_by_id(id);

  @override
  Future<int> insert(attendance model) async {
    model.created_at = DateTime.now();
    model.status = 0;
    return dao.insert(model);
  }

  @override
  Future<int> update(attendance model) async {
    model.updated_at = DateTime.now();
    return dao.update(model);
  }

  @override
  Future<void> delete_logical(int id) async {
    final item = await dao.get_by_id(id);
    if (item == null) return;

    item.deleted = true;
    await dao.update(item);
  }

  @override
  Future<void> activate(int id) async {
    final item = await dao.get_by_id(id);
    if (item == null) return;

    item.deleted = false;
    await dao.update(item);
  }

  @override
  Future<void> finish_attendance({required int id, String? image_path, String? notes}) async {
    final item = await dao.get_by_id(id);
    if (item == null) return;

    item.status = 2;
    item.image_path = image_path;
    item.notes = notes;
    item.finished_at = DateTime.now();

    await dao.update(item);
  }
}
