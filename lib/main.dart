import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../di/injection.dart';
import '../cubits/attendance_list_cubit.dart';
import '../cubits/attendance_form_cubit.dart';
import '../cubits/attendance_execution_cubit.dart';
import '../models/attendance.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configure_dependencies();

  runApp(const TestApp());
}

class TestApp extends StatelessWidget {
  const TestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<Attendance_list_cubit>(
          create: (_) => get_it<Attendance_list_cubit>()..load(),
        ),
        BlocProvider<AttendanceFormCubit>(
          create: (_) => get_it<AttendanceFormCubit>(),
        ),
        BlocProvider<AttendanceExecutionCubit>(
          create: (_) => get_it<AttendanceExecutionCubit>(),
        ),
      ],
      child: MaterialApp(
        title: 'Teste Atendimentos',
        home: TestPage(),
      ),
    );
  }
}

class TestPage extends StatelessWidget {
  TestPage({super.key});

  final titleController = TextEditingController();
  final notesController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final listCubit = context.read<Attendance_list_cubit>();
    final formCubit = context.read<AttendanceFormCubit>();
    final execCubit = context.read<AttendanceExecutionCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Teste Atendimentos')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(labelText: 'Título do Atendimento'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () async {
                final att = Attendance(
                  title: 'Titulo da Atividade',
                  status: 0,
                );
                await formCubit.save(att);
                listCubit.load();
              },
              child: const Text('Criar Atendimento'),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: BlocBuilder<Attendance_list_cubit, dynamic>(
                builder: (context, state) {
                  if (state is AttendanceListLoaded) {
                    return ListView.builder(
                      itemCount: state.items.length,
                      itemBuilder: (_, index) {
                        final att = state.items[index];
                        return ListTile(
                          title: Text(att.title),
                          subtitle: Text('Status: \${att.status}'),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.check),
                                onPressed: () async {
                                  await execCubit.finish_attendance(
                                    id: att.id!,
                                    notes: 'Finalizado pelo teste',
                                    image_path: null,
                                  );
                                  listCubit.load();
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () async {
                                  await listCubit.delete(att.id!);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
