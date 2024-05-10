import 'package:flutter_triple/flutter_triple.dart';
import 'package:intl/intl.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/pages/task/controller/task_controller.dart';
import 'package:flutter/material.dart' hide Badge;

class TaskPage extends StatefulWidget {
  final TaskController controller;
  final Task task;

  const TaskPage({super.key, required this.controller, required this.task});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> with TickerProviderStateMixin {
  TaskController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    controller.init(showSnackBar, widget.task, TabController(length: 2, vsync: this, initialIndex: 0));
  }

  @override
  Widget build(BuildContext context) {
    List<Goal?> goalsWithEmptyOption = [null];
    goalsWithEmptyOption.addAll(controller.state.goalList);
    return Scaffold(
        appBar: AppBar(
          title: const Text('Nova Tarefa'),
          centerTitle: true,
        ),
      body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 50),
                  child: Form(
                    key: controller.formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: TextFormField(
                            controller: controller.nameController,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'Nome',
                            ),
                            keyboardType: TextInputType.text,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter some text';
                              }
                              return null;
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: TextFormField(
                            controller: controller.descriptionController,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'Descrição',
                            ),
                            keyboardType: TextInputType.text,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Stack(
                            alignment: Alignment.centerRight,
                            children: [
                              TextFormField(
                                controller: controller.dateController,
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  labelText: 'Data',
                                ),
                                keyboardType: TextInputType.number,
                                readOnly: true,
                                onTap: () async {
                                  await showDate();
                                },
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter some number';
                                  }
                                  return null;
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.calendar_month),
                                onPressed: () async {
                                  await showDate();
                                },
                              )
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: TextFormField(
                            controller: controller.timeController,
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'Tempo (Minutos)',
                            ),
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter some number';
                              }
                              return null;
                            },
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: DropdownButtonFormField<Goal>(
                            hint: const Text(''),
                            decoration: const InputDecoration(
                              border: OutlineInputBorder(),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black38),
                              ),
                              labelText: 'Meta',
                            ),
                            value: controller.state.task?.goal,
                            onChanged: (Goal? newValue) {
                              if (newValue != null ||
                                  goalsWithEmptyOption.contains(null)) {
                                controller.updateGoal(newValue);
                              }
                            },
                            items: goalsWithEmptyOption
                                .map<DropdownMenuItem<Goal>>((Goal? value) {
                              return DropdownMenuItem<Goal>(
                                value: value,
                                child: Text(
                                  value?.name ?? '',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                          color: Colors.grey,
                                          fontWeight: FontWeight.w700),
                                ),
                              );
                            }).toList(),
                            isExpanded: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      bottomSheet: BottomSheet(
        onClosing: () {},
        builder: (context) {
          return Container(
            height: 50,
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      onPressed: controller.isLoading
                          ? null
                          : () {
                        if (controller.formKey.currentState!
                            .validate()) {
                          controller.saveTask(widget.task);
                        }
                      },
                      child: controller.isLoading
                          ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator())
                          : const Text('Salvar'),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  Future<void> showDate() async {
    showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(
        const Duration(days: 365),
      ),
    ).then((selectedDate) {
      if (selectedDate != null) {
        showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
        ).then((selectedTime) {
          if (selectedTime != null) {
            DateTime selectedDateTime = DateTime(
              selectedDate.year,
              selectedDate.month,
              selectedDate.day,
              selectedTime.hour,
              selectedTime.minute,
            );
            final DateFormat formatter =
            DateFormat('dd/MM/yyyy HH:mm:ss');
            String formattedDate =
            formatter.format(selectedDateTime);
            controller.dateController.text =
                formattedDate;
                    }
        });
      }
    });
  }
}
