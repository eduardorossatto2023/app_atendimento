import 'package:flutter/foundation.dart';
class Attendance {
final DateTime? updatedAt;


Attendance({
this.id,
required this.title,
required this.description,
this.imagePath,
this.status = 'ativo',
this.isActive = true,
DateTime? createdAt,
this.updatedAt,
}) : createdAt = createdAt ?? DateTime.now();


Attendance copyWith({
int? id,
String? title,
String? description,
String? imagePath,
String? status,
bool? isActive,
DateTime? createdAt,
DateTime? updatedAt,
}) {
return Attendance(
id: id ?? this.id,
title: title ?? this.title,
description: description ?? this.description,
imagePath: imagePath ?? this.imagePath,
status: status ?? this.status,
isActive: isActive ?? this.isActive,
createdAt: createdAt ?? this.createdAt,
updatedAt: updatedAt ?? this.updatedAt,
);
}


Map<String, dynamic> toMap() => {
'id': id,
'title': title,
'description': description,
'imagePath': imagePath,
'status': status,
'isActive': isActive ? 1 : 0,
'createdAt': createdAt.toIso8601String(),
'updatedAt': updatedAt?.toIso8601String(),
};


factory Attendance.fromMap(Map<String, dynamic> map) => Attendance(
id: map['id'] as int?,
title: map['title'] as String,
description: map['description'] as String,
imagePath: map['imagePath'] as String?,
status: map['status'] as String? ?? 'ativo',
isActive: (map['isActive'] as int? ?? 1) == 1,
createdAt: DateTime.parse(map['createdAt'] as String),
updatedAt: map['updatedAt'] != null ? DateTime.parse(map['updatedAt'] as String) : null,
);
}