import 'package:flutter/material.dart';
import 'package:routines_app/app/domain/localization/localization.dart';

class ExpansionPanelListSync extends StatefulWidget {
  final String name;
  final String? desc;
  final String? end;
  final bool isTask;
  final bool? isHabit;
  final Widget body;
  final bool active;

  const ExpansionPanelListSync({
    Key? key,
    required this.name,
    required this.isTask,
    this.isHabit,
    this.desc,
    this.end,
    required this.body,
    required this.active,
  }) : super(key: key);

  @override
  State<ExpansionPanelListSync> createState() => _ExpansionPanelListSyncState();
}

class _ExpansionPanelListSyncState extends State<ExpansionPanelListSync> {
  bool show = false;

  String get name => widget.name;

  String get desc => widget.desc?.toString() ?? '';

  String get end => widget.end?.toString() ?? '';

  bool get isTask => widget.isTask;

  bool get isHabit => widget.isHabit ?? false;

  Widget get body => widget.body;

  bool get active => widget.active;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(25),
      child: ExpansionPanelList(
        expansionCallback: (int index, bool isExpanded) {
          setState(() {
            show = !show;
          });
        },
        children: [
          ExpansionPanel(
            backgroundColor: active ? Theme.of(context).colorScheme.surface : Theme.of(context).colorScheme.error,
            canTapOnHeader: true,
            headerBuilder: (BuildContext context, bool isExpanded) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: Row(
                        children: [
                          Text(
                            name,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                                isTask || isHabit
                                    ? isTask
                                        ? 'Meta |'
                                        : 'Frequência |'
                                    : 'Prazo |',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(color: Colors.grey[800])),
                            const SizedBox(
                              width: 3,
                            ),
                            Text(desc,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(color: Colors.grey)),
                          ],
                        ),
                        end != ''
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(isTask ? 'Duração |' : 'Horário |',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall!
                                          .copyWith(color: Colors.grey[800])),
                                  const SizedBox(
                                    width: 3,
                                  ),
                                  Text(
                                    isTask ? end + 'min' : end + 'hrs',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleSmall!
                                        .copyWith(
                                          color: Colors.grey,
                                        ),
                                  ),
                                ],
                              )
                            : const SizedBox(
                                height: 1,
                                width: 20,
                              ),
                      ],
                    ),
                  ],
                ),
              );
            },
            body: Padding(
              padding:
                  const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
              child: body,
            ),
            isExpanded: show,
          ),
        ],
      ),
    );
  }
}
