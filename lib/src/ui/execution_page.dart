import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/attendance.dart';
import '../di/injection.dart';
import '../repositories/attendance_repository.dart';
import '../blocs/attendance_execution_cubit.dart';

class ExecutionPage extends StatelessWidget {
  final Attendance attendance;
  const ExecutionPage({required this.attendance, super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AttendanceExecutionCubit(getIt<AttendanceRepository>()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Realizar Atendimento')),
        body: _ExecutionForm(attendance: attendance),
      ),
    );
  }
}

class _ExecutionForm extends StatefulWidget {
  final Attendance attendance;
  const _ExecutionForm({required this.attendance});

  @override
  State<_ExecutionForm> createState() => _ExecutionFormState();
}

class _ExecutionFormState extends State<_ExecutionForm> {
  String? _imagePath;
  final _obsController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final XFile? picked = await _picker.pickImage(source: ImageSource.camera, imageQuality: 80);
    if (picked != null) {
      setState(() {
        _imagePath = picked.path;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AttendanceExecutionCubit>();
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(widget.attendance.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(widget.attendance.description),
          const SizedBox(height: 12),
          _imagePath != null ? Image.file(File(_imagePath!)) : const SizedBox(height: 150, child: Center(child: Text('Nenhuma imagem'))),
          const SizedBox(height: 8),
          ElevatedButton.icon(onPressed: _pickImage, icon: const Icon(Icons.camera_alt), label: const Text('Capturar imagem')),
          const SizedBox(height: 8),
          TextField(controller: _obsController, maxLines: 4, decoration: const InputDecoration(labelText: 'Observações')),
          const SizedBox(height: 12),
          BlocConsumer<AttendanceExecutionCubit, ExecutionState>(
            listener: (context, state) {
              if (state.error != null) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Erro: \${state.error}')));
              }
            },
            builder: (context, state) {
              return ElevatedButton(
                onPressed: state.processing
                    ? null
                    : () async {
                        await cubit.execute(widget.attendance, imagePath: _imagePath, observations: _obsController.text);
                        Navigator.of(context).pop();
                      },
                child: state.processing ? const CircularProgressIndicator() : const Text('Finalizar atendimento'),
              );
            },
          )
        ],
      ),
    );
  }
}