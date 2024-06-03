import 'package:badges/badges.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:flutter_triple/flutter_triple.dart';
import 'package:routines_app/app/domain/entities/goal.dart';
import 'package:routines_app/app/domain/entities/habit.dart';
import 'package:routines_app/app/domain/entities/task.dart';
import 'package:routines_app/app/domain/utils/date_util.dart';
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
    controller.init(TabController(length: 3, vsync: this, initialIndex: 0));
    controller.observer(
      onError: (error) => SnackbarManagerWidget.showMessage(context, error),
    );
  }

  TabBar get _tabBar => TabBar(
        labelColor: Theme.of(context).colorScheme.onPrimary,
        indicatorColor: Theme.of(context).colorScheme.onSecondary,
        controller: controller.tabController,
        tabs: [
          Tab(
            icon: Badge(
              position: BadgePosition.topEnd(top: -16, end: -20),
              badgeContent: Text(
                controller.state.tasks.length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
              showBadge: controller.state.tasks.isNotEmpty,
              child: Text('Tarefas'),
            ),
            height: 66.0,
          ),
          Tab(
            icon: Badge(
              position: BadgePosition.topEnd(top: -16, end: -20),
              badgeContent: Text(
                controller.state.goals.length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
              showBadge: controller.state.goals.isNotEmpty,
              child: Text('Metas'),
            ),
            height: 66.0,
          ),
          Tab(
            icon: Badge(
              position: BadgePosition.topEnd(top: -16, end: -20),
              badgeContent: Text(
                controller.state.habits.length.toString(),
                style: const TextStyle(color: Colors.white),
              ),
              showBadge: controller.state.habits.isNotEmpty,
              child: Text('Hábitos'),
            ),
            height: 66.0,
          ),
        ],
      );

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
        return DefaultTabController(
          length: 2,
          child: Scaffold(
              appBar: AppBar(
                title: Text('Sincronização'),
                centerTitle: true,
                bottom: PreferredSize(
                  preferredSize: _tabBar.preferredSize,
                  child: Material(
                    color: Theme.of(context).colorScheme.primary,
                    child: _tabBar,
                  ),
                ),
                backgroundColor: Theme.of(context).colorScheme.primary,
                leading: BackButton(
                  color: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TabBarView(
                    controller: controller.tabController,
                    children: [
                      SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: tasks(triple.state.tasks),
                      ),
                      SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: goals(triple.state.goals),
                      ),
                      SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: habits(triple.state.habits),
                      ),
                    ],
                  ),
                ),
              ),
              floatingActionButton: controller.hasRecords
                  ? ShimmerWidget(
                      child: ShimmerLoadingWidget(
                        isLoading: triple.state.isSyncing,
                        child: FloatingActionButton(
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          onPressed: controller.sync,
                          child: Icon(Icons.upload,
                              color: Theme.of(context).colorScheme.onPrimary),
                        ),
                      ),
                    )
                  : null),
        );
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
              padding: const EdgeInsets.only(bottom: 16),
              child: ExpansionPanelListSync(
                name: e.name,
                isTask: true,
                desc: e.goal != null ? e.goal!.name : 'N/A',
                end: e.time.toString(),
                active: e.isActive,
                body: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(e.description!,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .copyWith(color: Colors.grey)),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Divider(thickness: 2, color: Colors.grey[800]),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Data de início ',
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .copyWith(color: Colors.grey[800])),
                        const SizedBox(
                          height: 3,
                        ),
                        Text(
                          DateUtil.formatDateWithTime(e.beginTaskDate),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style:
                              Theme.of(context).textTheme.titleSmall!.copyWith(
                                    color: Colors.grey,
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

  Widget goals(List<Goal> goals) {
    if (goals.isEmpty) {
      return noRecordsToSync();
    }
    return Column(
      children: goals
          .map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: ExpansionPanelListSync(
                name: e.name,
                desc: DateUtil.formatDate(e.deadline!),
                isTask: false,
                isHabit: false,
                active: e.isActive,
                body: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(e.description!,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall!
                            .copyWith(color: Colors.grey)),
                  ],
                ),
              ),
            ),
          )
          .toList(),
    );
  }

  Widget habits(List<Habit> habits) {
    if (habits.isEmpty) {
      return noRecordsToSync();
    }
    return Column(
      children: habits
          .map(
            (e) => Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: ExpansionPanelListSync(
                name: e.name,
                isTask: false,
                isHabit: true,
                desc: e.frequency.nome,
                end: e.hour,
                active: e.isActive,
                body: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(e.description,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium!
                                .copyWith(color: Colors.grey)),
                      ],
                    ),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Divider(thickness: 2),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Deixa',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(color: Colors.grey[800])),
                            const SizedBox(
                              width: 3,
                            ),
                            Text(
                              e.cue != '' ? e.cue : 'N/A',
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
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Ação',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(color: Colors.grey[800])),
                            const SizedBox(
                              width: 3,
                            ),
                            Text(
                              e.action != '' ? e.action : 'N/A',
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
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(e.reward.length > 4 ? 'Recompensa.' : 'Reco.',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
                                    .copyWith(color: Colors.grey[800])),
                            const SizedBox(
                              width: 3,
                            ),
                            Text(
                              e.reward != '' ? e.reward : 'N/A',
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
      child: Text('Nenhum registro para sincronizar!',
          style: Theme.of(context)
              .textTheme
              .titleMedium!
              .copyWith(color: Colors.grey[800])),
    );
  }
}
