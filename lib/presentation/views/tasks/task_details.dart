import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:todo_riverpod/domain/models/tasks.dart';
import 'package:todo_riverpod/presentation/providers/task_provider.dart';
import 'package:todo_riverpod/presentation/providers/tasks_provider.dart';

class TaskDetailScreen extends ConsumerStatefulWidget {
  const TaskDetailScreen({super.key});

  @override
  ConsumerState<TaskDetailScreen> createState() => _TaskDetailScreenState();
}

class _TaskDetailScreenState extends ConsumerState<TaskDetailScreen> {
  bool _isLoading = false;
  bool _isEditing = false;
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    final task = ref.read(selectedTaskProvider);
    _titleController = TextEditingController(text: task?.title ?? '');
    _descriptionController = TextEditingController(
      text: task?.description ?? '',
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  String _formatDate(DateTime? date) {
    if (date == null) return 'No disponible';
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }

  Future<void> _toggleTaskStatus() async {
    final task = ref.read(selectedTaskProvider);
    if (task == null) return;

    setState(() => _isLoading = true);

    try {
      final updatedTask = TaskModel(
        id: task.id,
        userId: task.userId,
        title: task.title,
        description: task.description,
        isDone: !task.isDone,
        createdAt: task.createdAt,
        updatedAt: DateTime.now(),
      );

      await ref.read(tasksNotifierProvider.notifier).updateTask(updatedTask);
      ref.read(selectedTaskProvider.notifier).setTask(updatedTask);

      if (mounted) {
        _showSuccessSnackBar(
          updatedTask.isDone
              ? '✓ Tarea marcada como completada'
              : '○ Tarea marcada como pendiente',
        );
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('Error al actualizar la tarea: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _saveChanges() async {
    if (!_formKey.currentState!.validate()) return;

    final task = ref.read(selectedTaskProvider);
    if (task == null) return;

    setState(() => _isLoading = true);

    try {
      final updatedTask = TaskModel(
        id: task.id,
        userId: task.userId,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        isDone: task.isDone,
        createdAt: task.createdAt,
        updatedAt: DateTime.now(),
      );

      await ref.read(tasksNotifierProvider.notifier).updateTask(updatedTask);
      ref.read(selectedTaskProvider.notifier).setTask(updatedTask);

      if (mounted) {
        setState(() => _isEditing = false);
        _showSuccessSnackBar('Tarea actualizada exitosamente');
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('Error al actualizar la tarea: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _deleteTask() async {
    final task = ref.read(selectedTaskProvider);
    if (task == null || task.id == null) return;

    final confirmed = await _showDeleteConfirmationDialog();
    if (!confirmed) return;

    setState(() => _isLoading = true);

    try {
      await ref.read(tasksNotifierProvider.notifier).deleteTask(task.id!);

      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Tarea eliminada exitosamente'),
            backgroundColor: Colors.green.shade600,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('Error al eliminar la tarea: $e');
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<bool> _showDeleteConfirmationDialog() async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Eliminar tarea'),
            content: const Text(
              '¿Estás seguro de que quieres eliminar esta tarea?',
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).pop(false),
                child: const Text('Cancelar'),
              ),
              TextButton(
                onPressed: () => Navigator.of(context).pop(true),
                style: TextButton.styleFrom(foregroundColor: Colors.red),
                child: const Text('Eliminar'),
              ),
            ],
          ),
        ) ??
        false;
  }

  void _showErrorSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green.shade600,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final task = ref.watch(selectedTaskProvider);
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 360;

    if (task == null) {
      return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              color: Colors.grey.shade800,
            ),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: const Center(child: Text('No se encontró la tarea')),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios_rounded, color: Colors.grey.shade800),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            _isEditing ? 'Editar Tarea' : 'Detalles de Tarea',
            style: TextStyle(
              color: Colors.grey.shade800,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        actions: [
          if (!_isEditing && !isSmallScreen)
            IconButton(
              icon: Icon(Icons.edit, color: Colors.blue.shade600),
              onPressed: _isLoading
                  ? null
                  : () => setState(() => _isEditing = true),
              tooltip: 'Editar',
            ),
          if (!_isEditing)
            PopupMenuButton<String>(
              icon: Icon(
                isSmallScreen ? Icons.more_vert : Icons.delete,
                color: isSmallScreen
                    ? Colors.grey.shade700
                    : Colors.red.shade600,
              ),
              onSelected: (value) {
                if (value == 'edit') {
                  setState(() => _isEditing = true);
                } else if (value == 'delete') {
                  _deleteTask();
                }
              },
              itemBuilder: (context) => [
                if (isSmallScreen)
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit, color: Colors.blue),
                        SizedBox(width: 12),
                        Text('Editar'),
                      ],
                    ),
                  ),
                PopupMenuItem(
                  value: 'delete',
                  child: Row(
                    children: [
                      Icon(Icons.delete, color: Colors.red.shade600),
                      const SizedBox(width: 12),
                      const Text('Eliminar'),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _isEditing
          ? _buildEditMode(task)
          : _buildViewMode(task),
    );
  }

  Widget _buildViewMode(TaskModel task) {
    final size = MediaQuery.of(context).size;
    final horizontalPadding = size.width * 0.05;
    final verticalSpacing = size.height * 0.02;
    final iconSize = size.width * 0.08;
    final titleFontSize = size.width * 0.045;
    final bodyFontSize = size.width * 0.04;

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalSpacing,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: BoxDecoration(
              color: task.isDone ? Colors.green.shade50 : Colors.orange.shade50,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: task.isDone
                    ? Colors.green.shade200
                    : Colors.orange.shade200,
                width: 2,
              ),
            ),
            padding: EdgeInsets.all(horizontalPadding),
            child: Row(
              children: [
                Icon(
                  task.isDone
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: task.isDone
                      ? Colors.green.shade700
                      : Colors.orange.shade700,
                  size: iconSize,
                ),
                SizedBox(width: horizontalPadding * 0.8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          task.isDone ? 'Completada' : 'Pendiente',
                          style: TextStyle(
                            fontSize: titleFontSize,
                            fontWeight: FontWeight.bold,
                            color: task.isDone
                                ? Colors.green.shade700
                                : Colors.orange.shade700,
                          ),
                        ),
                      ),
                      SizedBox(height: verticalSpacing * 0.2),
                      Text(
                        task.isDone
                            ? 'Esta tarea ha sido completada'
                            : 'Esta tarea está pendiente',
                        style: TextStyle(
                          fontSize: bodyFontSize * 0.9,
                          color: task.isDone
                              ? Colors.green.shade600
                              : Colors.orange.shade600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: verticalSpacing),
          _buildInfoCard(
            icon: Icons.title_rounded,
            label: 'Título',
            content: task.title,
            fontSize: titleFontSize,
            padding: horizontalPadding,
          ),
          SizedBox(height: verticalSpacing),
          _buildInfoCard(
            icon: Icons.description_outlined,
            label: 'Descripción',
            content: task.description,
            fontSize: bodyFontSize,
            padding: horizontalPadding,
          ),
          SizedBox(height: verticalSpacing),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            padding: EdgeInsets.all(horizontalPadding),
            child: Column(
              children: [
                _buildDateRow(
                  icon: Icons.calendar_today,
                  label: 'Creada:',
                  date: task.createdAt,
                  fontSize: bodyFontSize * 0.9,
                ),
                if (task.updatedAt != null) ...[
                  SizedBox(height: verticalSpacing * 0.6),
                  _buildDateRow(
                    icon: Icons.update,
                    label: 'Actualizada:',
                    date: task.updatedAt,
                    fontSize: bodyFontSize * 0.9,
                  ),
                ],
              ],
            ),
          ),
          SizedBox(height: verticalSpacing * 1.5),
          ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: size.height * 0.06,
              maxHeight: size.height * 0.08,
            ),
            child: ElevatedButton(
              onPressed: _isLoading ? null : _toggleTaskStatus,
              style: ElevatedButton.styleFrom(
                backgroundColor: task.isDone
                    ? Colors.orange.shade600
                    : Colors.green.shade600,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalSpacing * 0.6,
                ),
              ),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      task.isDone ? Icons.replay : Icons.check_circle_outline,
                      size: iconSize * 0.6,
                    ),
                    SizedBox(width: horizontalPadding * 0.6),
                    Text(
                      task.isDone
                          ? 'Marcar como Pendiente'
                          : 'Marcar como Completada',
                      style: TextStyle(
                        fontSize: bodyFontSize,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String label,
    required String content,
    required double fontSize,
    required double padding,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              padding,
              padding,
              padding,
              padding * 0.4,
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.blue.shade600, size: fontSize * 1.2),
                SizedBox(width: padding * 0.6),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: fontSize * 0.9,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade800,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(padding, 0, padding, padding),
            child: Text(
              content,
              style: TextStyle(
                fontSize: fontSize,
                color: Colors.grey.shade900,
                fontWeight: FontWeight.w500,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateRow({
    required IconData icon,
    required String label,
    required DateTime? date,
    required double fontSize,
  }) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: fontSize * 1.2),
        SizedBox(width: MediaQuery.of(context).size.width * 0.03),
        Text(
          label,
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w600,
            color: Colors.grey.shade600,
          ),
        ),
        SizedBox(width: MediaQuery.of(context).size.width * 0.02),
        Expanded(
          child: Text(
            _formatDate(date),
            style: TextStyle(fontSize: fontSize, color: Colors.grey.shade700),
            textAlign: TextAlign.end,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  Widget _buildEditMode(TaskModel task) {
    final size = MediaQuery.of(context).size;
    final horizontalPadding = size.width * 0.05;
    final verticalSpacing = size.height * 0.02;
    final fontSize = size.width * 0.04;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding,
            vertical: verticalSpacing,
          ),
          children: [
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      horizontalPadding,
                      horizontalPadding,
                      horizontalPadding * 0.4,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.title_rounded,
                          color: Colors.blue.shade600,
                          size: fontSize * 1.2,
                        ),
                        SizedBox(width: horizontalPadding * 0.6),
                        Text(
                          'Título',
                          style: TextStyle(
                            fontSize: fontSize,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      0,
                      horizontalPadding,
                      horizontalPadding,
                    ),
                    child: TextFormField(
                      controller: _titleController,
                      enabled: !_isLoading,
                      decoration: InputDecoration(
                        hintText: 'Escribe el título de la tarea',
                        hintStyle: TextStyle(color: Colors.grey.shade400),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Colors.blue.shade600,
                            width: 2,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.red),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 2,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding * 0.8,
                          vertical: verticalSpacing * 0.8,
                        ),
                      ),
                      style: TextStyle(fontSize: fontSize),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'El título es requerido';
                        }
                        if (value.trim().length < 3) {
                          return 'El título debe tener al menos 3 caracteres';
                        }
                        return null;
                      },
                      textCapitalization: TextCapitalization.sentences,
                      maxLength: 100,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: verticalSpacing),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      horizontalPadding,
                      horizontalPadding,
                      horizontalPadding * 0.4,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.description_outlined,
                          color: Colors.blue.shade600,
                          size: fontSize * 1.2,
                        ),
                        SizedBox(width: horizontalPadding * 0.6),
                        Text(
                          'Descripción',
                          style: TextStyle(
                            fontSize: fontSize,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey.shade800,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                      horizontalPadding,
                      0,
                      horizontalPadding,
                      horizontalPadding,
                    ),
                    child: TextFormField(
                      controller: _descriptionController,
                      enabled: !_isLoading,
                      decoration: InputDecoration(
                        hintText: 'Describe los detalles de la tarea',
                        hintStyle: TextStyle(color: Colors.grey.shade400),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(color: Colors.grey.shade300),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                            color: Colors.blue.shade600,
                            width: 2,
                          ),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(color: Colors.red),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Colors.red,
                            width: 2,
                          ),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding * 0.8,
                          vertical: verticalSpacing * 0.8,
                        ),
                      ),
                      style: TextStyle(fontSize: fontSize),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'La descripción es requerida';
                        }
                        return null;
                      },
                      maxLines: null,
                      minLines: 4,
                      textCapitalization: TextCapitalization.sentences,
                      maxLength: 500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: verticalSpacing * 1.5),
            Row(
              children: [
                Expanded(
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: size.height * 0.06,
                      maxHeight: size.height * 0.08,
                    ),
                    child: OutlinedButton(
                      onPressed: _isLoading
                          ? null
                          : () {
                              setState(() {
                                _isEditing = false;
                                _titleController.text = task.title;
                                _descriptionController.text = task.description;
                              });
                            },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.grey.shade700,
                        side: BorderSide(color: Colors.grey.shade300, width: 2),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding * 0.8,
                          vertical: verticalSpacing * 0.6,
                        ),
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          'Cancelar',
                          style: TextStyle(
                            fontSize: fontSize,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: horizontalPadding * 0.8),
                Expanded(
                  flex: 2,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: size.height * 0.06,
                      maxHeight: size.height * 0.08,
                    ),
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _saveChanges,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade600,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        disabledBackgroundColor: Colors.grey.shade300,
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding * 0.8,
                          vertical: verticalSpacing * 0.6,
                        ),
                      ),
                      child: _isLoading
                          ? SizedBox(
                              height: size.height * 0.03,
                              width: size.height * 0.03,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.save, size: fontSize * 1.2),
                                  SizedBox(width: horizontalPadding * 0.6),
                                  Text(
                                    'Guardar Cambios',
                                    style: TextStyle(
                                      fontSize: fontSize,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 0.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
