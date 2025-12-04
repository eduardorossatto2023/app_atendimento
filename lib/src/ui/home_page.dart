import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/attendance_list_cubit.dart';
import '../di/injection.dart';
import '../repositories/attendance_repository.dart';
import '../execution_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => Attendance_list_cubit(getIt<AttendanceRepository>())..load(),
      child: Scaffold(
        appBar: AppBar(title: const Text('Atendimentos')),
        body: const AttendanceListView(),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.add),
          onPressed: () {
            // abrir form de inclusão (não implementado aqui)
          },
        ),
      ),
    );
  }
}

class AttendanceListView extends StatelessWidget {
  const AttendanceListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<Attendance_list_cubit, AttendanceListState>(
      builder: (context, state) {
        if (state.loading) return const Center(child: CircularProgressIndicator());
        if (state.error != null) return Center(child: Text('Erro: \${state.error}'));

        if (state.items.isEmpty) return const Center(child: Text('Nenhum atendimento.'));

        return ListView.builder(
          itemCount: state.items.length,
          itemBuilder: (context, i) {
            final a = state.items[i];
            return ListTile(
              title: Text(a.title),
              subtitle: Text('Status: \${a.status} — Criado: \${a.createdAt.toLocal()}'),
              trailing: PopupMenuButton<String>(
                onSelected: (v) async {
                  if (v == 'exec') {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => ExecutionPage(attendance: a)));
                  } else if (v == 'del') {
                    await context.read<Attendance_list_cubit>().delete(a.id!);
                  } else if (v == 'toggle') {
                    await context.read<Attendance_list_cubit>().toggleActive(a.id!, !a.isActive);
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(value: 'exec', child: Text('Realizar')),
                  const PopupMenuItem(value: 'del', child: Text('Excluir (lógico)')),
                  PopupMenuItem(value: 'toggle', child: Text(a.isActive ? 'Desativar' : 'Ativar')),
                ],
              ),
            );
          },
        );
      },
    );
  }
}