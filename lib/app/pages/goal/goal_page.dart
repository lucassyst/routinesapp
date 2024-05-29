import 'package:intl/intl.dart';
import 'package:routines_app/app/domain/entities/IconModel.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/pages/goal/controller/goal_controller.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_iconpicker/flutter_iconpicker.dart'
as FlutterIconPicker;

class GoalPage extends StatefulWidget {
  final GoalController controller;
  final Goal goal;

  GoalPage({super.key, required this.controller, required this.goal});

  @override
  State<GoalPage> createState() => _GoalPageState();
}

class _GoalPageState extends State<GoalPage> with TickerProviderStateMixin {
  GoalController get controller => widget.controller;

  pickIcon() async {
    IconData? selectedIcon = await FlutterIconPicker.showIconPicker(context,
        iconPackModes: [FlutterIconPicker.IconPack.material]);

    if (selectedIcon != null ) {
      setState(() {
        IconModel icon = IconModel.zero();
        icon.codePoint = selectedIcon.codePoint;
        icon.fontFamily = selectedIcon.fontFamily!;
        controller.state.goal!.icon = icon;
      });
      debugPrint('Picked Icon:  $selectedIcon');
    }
  }

  @override
  void initState() {
    super.initState();
    controller.init(showSnackBar, widget.goal,
        TabController(length: 2, vsync: this, initialIndex: 0));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nova Meta'),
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
                        padding: const EdgeInsets.only(bottom: 20),
                        child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: InkWell(
                              onTap: pickIcon,
                              child: Icon(controller.state.goal?.icon?.toIconData() ?? Icons.ac_unit, size: 40,
                                  key: ValueKey<IconData>(controller.state.goal?.icon?.toIconData() ?? Icons.ac_unit)),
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
                              controller: controller.deadlineController,
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                labelText: 'Prazo',
                              ),
                              keyboardType: TextInputType.number,
                              readOnly: true,
                              onTap: () async {
                                await showDate();
                              },
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter some date';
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
                          controller.saveGoal(widget.goal);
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
        final DateFormat formatter =
        DateFormat('dd/MM/yyyy');
        String formattedDate =
        formatter.format(selectedDate);
        controller.deadlineController.text =
            formattedDate;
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
