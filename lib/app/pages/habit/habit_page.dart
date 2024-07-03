import 'package:flutter_iconpicker/flutter_iconpicker.dart'
    as FlutterIconPicker;
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:routines_app/app/domain/entities/IconModel.dart';
import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:flutter/material.dart';
import 'package:routines_app/app/domain/enum/frequency_enum.dart';
import 'package:routines_app/app/pages/habit/controller/habit_controller.dart';

class HabitPage extends StatefulWidget {
  final HabitController controller;
  final Habit habit;

  HabitPage({super.key, required this.controller, required this.habit});

  @override
  State<HabitPage> createState() => _HabitPageState();
}

class _HabitPageState extends State<HabitPage> with TickerProviderStateMixin {
  HabitController get controller => widget.controller;

  pickIcon() async {
    IconData? selectedIcon = await FlutterIconPicker.showIconPicker(context,
        iconPackModes: [FlutterIconPicker.IconPack.material]);

    if (selectedIcon != null) {
      setState(() {
        IconModel icon = IconModel.zero();
        icon.codePoint = selectedIcon.codePoint;
        icon.fontFamily = selectedIcon.fontFamily!;
        controller.state.habit!.icon = icon;
      });
      debugPrint('Picked Icon:  $selectedIcon');
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.init(showSnackBar, widget.habit);
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Novo Hábito'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Form(
                  key: controller.formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: InkWell(
                              onTap: pickIcon,
                              child: Icon(
                                  controller.state.habit?.icon?.toIconData() ??
                                      Icons.ac_unit,
                                  size: 40,
                                  key: ValueKey<IconData>(controller
                                          .state.habit?.icon
                                          ?.toIconData() ??
                                      Icons.ac_unit)),
                            )),
                      ),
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
                              controller: controller.hourController,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'Horário',
                              ),
                              keyboardType: TextInputType.number,
                              readOnly: true,
                              onTap: () async {
                                await showTime();
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter some number';
                                }
                                return null;
                              },
                            ),
                            IconButton(
                              icon: const Icon(Icons.access_time_sharp),
                              onPressed: () async {
                                await showTime();
                              },
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: TextFormField(
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Duração (Minutos)',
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
                        child: DropdownButtonFormField<FrequencyEnum>(
                          hint: const Text(''),
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: Colors.black38),
                            ),
                            labelText: 'Frequência',
                          ),
                          value: controller.state.habit?.frequency,
                          onChanged: (FrequencyEnum? newValue) {
                            setState(() {
                              controller.updateFrequency(newValue);
                            });
                          },
                          items: FrequencyEnum.list()
                              .map<DropdownMenuItem<FrequencyEnum>>(
                                  (FrequencyEnum? value) {
                            return DropdownMenuItem<FrequencyEnum>(
                              value: value,
                              child: Text(
                                value != null ? value.nome : '',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium!
                                    .copyWith(color: Colors.black54),
                              ),
                            );
                          }).toList(),
                          isExpanded: true,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: TextFormField(
                          controller: controller.cueController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Deixa',
                          ),
                          keyboardType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: TextFormField(
                          controller: controller.actionController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Ação',
                          ),
                          keyboardType: TextInputType.text,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: TextFormField(
                          controller: controller.rewardController,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Recompensa',
                          ),
                          keyboardType: TextInputType.text,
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
                              if (controller.formKey.currentState!.validate()) {
                                controller.saveHabit(widget.habit);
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

  Future<void> showTime() async {
    final DateFormat hourFormatter = DateFormat('HH:mm');
    DateTime date = controller.state.habit != null
        ? controller.state.habit!.beginDate
        : DateTime.now();
    showTimePicker(
      context: context,
      initialTime: controller.hourController.text.isNotEmpty
          ? TimeOfDay(
              hour: int.parse(controller.hourController.text.substring(0, 2)),
              minute: int.parse(controller.hourController.text.substring(3)),
            )
          : TimeOfDay.now(),
    ).then((selectedTime) {
      if (selectedTime != null) {
        DateTime selectedDateTime = DateTime(
          date.year,
          date.month,
          date.day,
          selectedTime.hour,
          selectedTime.minute,
        );
        String formattedHour = hourFormatter.format(selectedDateTime);
        controller.hourController.text = formattedHour;
        controller.state.habit!.beginDate = selectedDateTime;
      }
    });
  }

  void showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }
}
