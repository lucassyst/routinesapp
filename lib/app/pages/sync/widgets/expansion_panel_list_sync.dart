import 'package:flutter/material.dart';
import 'package:routines_app/app/domain/localization/localization.dart';

class ExpansionPanelListSync extends StatefulWidget {
  final String desc;
  final DateTime? end;
  final Widget body;
  const ExpansionPanelListSync({
    Key? key,
    required this.desc,
    this.end,
    required this.body,
  }) : super(key: key);

  @override
  State<ExpansionPanelListSync> createState() => _ExpansionPanelListSyncState();
}

class _ExpansionPanelListSyncState extends State<ExpansionPanelListSync> {
  bool show = false;

  String get desc => widget.desc;

  String get end => widget.end?.toString() ?? '';

  Widget get body => widget.body;

  @override
  Widget build(BuildContext context) {
    return ExpansionPanelList(
      expansionCallback: (int index, bool isExpanded) {
        setState(() {
          show = !show;
        });
      },
      children: [
        ExpansionPanel(
          canTapOnHeader: true,
          headerBuilder: (BuildContext context, bool isExpanded) {
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'labels.sync'.translate(),
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${'labels.pee'.translate()}:',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium!
                                  .copyWith(color: Colors.grey[800])),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(desc,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium!
                                  .copyWith(color: Colors.grey)),
                        ],
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('${'labels.material'.translate()}:',
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium!
                                  .copyWith(color: Colors.grey[800])),
                          const SizedBox(
                            width: 5,
                          ),
                          Text(
                            end,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(
                                  color: Colors.grey,
                                ),
                          ),
                        ],
                      )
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
    );
  }
}
