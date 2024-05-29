import 'package:flutter/material.dart';
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/pages/routine/controller/routine_controller.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';

class RoutinePage extends StatefulWidget {
  final RoutineController controller;

  const RoutinePage({super.key, required this.controller});

  @override
  State<RoutinePage> createState() => _RoutinePageState();
}

class _RoutinePageState extends State<RoutinePage> {
  List<TimeRegion> regions = [];
  RoutineController get controller => widget.controller;
  bool dataLoaded = false;

  int index = 0;
  double totalTask = 0;

  @override
  void initState() {
    controller.init();
    super.initState();
  }

  Future<void> loadData() async {
    await controller.loadTasks();
    await controller.loadHabits();
    setState(() {
      regions.addAll(controller.state.taskRegions);
      regions.addAll(controller.state.habitRegions);
      dataLoaded = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TripleBuilder<RoutineController, RoutineState>(
      store: controller,
      builder: (context, triple) {
        if (!dataLoaded) {
          loadData();
        }
        return Scaffold(
          body: !dataLoaded
              ? const Center(
            child: CircularProgressIndicator(),
          )
              : regions.isEmpty ? SfCalendar(
            view: CalendarView.week,
          ) : SfCalendar(
            view: CalendarView.week,
            specialRegions: regions,
            timeSlotViewSettings: TimeSlotViewSettings(
                numberOfDaysInView: 3
            ),
          ),
        );
      },
    );
  }

  void showEventTooltip(BuildContext context, String eventName) {
    final scaffold = ScaffoldMessenger.of(context);
    scaffold.showSnackBar(
      SnackBar(
        content: Text(eventName),
        duration: Duration(seconds: 2),
      ),
    );
  }

}
