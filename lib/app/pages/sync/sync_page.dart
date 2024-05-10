import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/domain/localization/localization.dart';
import 'package:routines_app/app/domain/widgets/no_internet/no_internet_widget.dart';
import 'package:routines_app/app/domain/widgets/unauthenticated/unauthenticated_widget.dart';
import 'package:routines_app/app/pages/sync/controller/sync_controller.dart';
import 'package:routines_app/app/widgets/shimmer/shimmer_widget.dart';
import 'package:routines_app/app/widgets/snackbar_manager/snackbar_manager_widget.dart';
import '../../domain/errors/network_error.dart';
import '../../domain/errors/unauthenticated.dart';
import 'widgets/expansion_panel_list_sync.dart';

class SyncPage extends StatefulWidget {
  final SyncController controller;

  const SyncPage({
    super.key,
    required this.controller,
  });

  @override
  State<SyncPage> createState() => _SyncPageState();
}

class _SyncPageState extends State<SyncPage> with TickerProviderStateMixin {
  SyncController get controller => widget.controller;

  @override
  void initState() {
    super.initState();
    controller.init();
    controller.observer(
      onError: (error) => SnackbarManagerWidget.showMessage(context, error),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TripleBuilder<SyncController, SyncState>(
      store: controller,
      builder: (context, triple) {
        if (triple.error is NoConnectionError) {
          return NoInternetWidget(
            onTryAgain: () {
              controller.sync();
            },
          );
        }
        if (triple.error is UnauthenticatedError) {
          return UnauthenticatedWidget(
            onTryAgain: () {
              controller.sync();
            },
          );
        }
        return Scaffold(
            appBar: AppBar(
              title: Text('titles.sync'.translate()),
              centerTitle: true,
            ),
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: tasks(triple.state.tasks),
                ),
              ),
            ),
            floatingActionButton: controller.hasRecords
                ? ShimmerWidget(
                    child: ShimmerLoadingWidget(
                      isLoading: triple.state.isSyncing,
                      child: FloatingActionButton(
                        onPressed: controller.sync,
                        child: const Icon(Icons.upload),
                      ),
                    ),
                  )
                : null);
      },
    );
  }

  Widget tasks(List<Task> tasks) {
    if (tasks.isEmpty) {
      return noRecordsToSync();
    }
    return Column(
      children: tasks
          .map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ExpansionPanelListSync(
                desc: e.name,
                end: e.endTaskDate,
                body: Column(
                  children: [
                    Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(e.description!,
                                      overflow: TextOverflow.ellipsis,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium!
                                          .copyWith(color: Colors.grey[800])),
                                ],
                              ),
                              const Padding(
                                padding: EdgeInsets.only(bottom: 8, top: 8),
                                child: Divider(thickness: 2),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text('${'labels.goodQuantity'.translate()}:',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(
                                                  color: Colors.grey[800])),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Text(
                                        e.beginTaskDate.toString(),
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
                                  ),
                                  Row(
                                    children: [
                                      Text('${'labels.refuseQuantity'.translate()}:',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(
                                                  color: Colors.grey[800])),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Text(
                                        e.isDone.toString(),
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
                                  ),
                                ],
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Text('${'labels.step'.translate()}:',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(
                                                  color: Colors.grey[800])),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Text(e.time.toString(),
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(color: Colors.grey)),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      Text('${'labels.mold'.translate()}:',
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(
                                                  color: Colors.grey[800])),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      Text(
                                          e.time.toString(),
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium!
                                              .copyWith(color: Colors.grey)),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  noRecordsToSync() {
    return Center(
      child: Text('labels.no_records_to_sync'.translate(),
          style: Theme.of(context)
              .textTheme
              .titleMedium!
              .copyWith(color: Colors.grey[800])),
    );
  }
}

/*
return Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(item.description,
                                        overflow: TextOverflow.ellipsis,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium!
                                            .copyWith(color: Colors.grey[800])),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Text('${'labels.unpainted'.translate()}:',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium!
                                                .copyWith(
                                                    color: Colors.grey[800])),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          item.sumUnpaintedCounts().toString(),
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
                                    ),
                                    Row(
                                      children: [
                                        Text('${'labels.painted'.translate()}:',
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleMedium!
                                                .copyWith(
                                                    color: Colors.grey[800])),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text(
                                          item.sumFinishedCounts().toString(),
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
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                          const Divider(thickness: 2),
                        ],
                      );
 */
