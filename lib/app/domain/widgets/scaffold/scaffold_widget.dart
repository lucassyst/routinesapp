import 'dart:io';

import 'package:badges/badges.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart' hide Badge;
import 'package:routines_app/app/di/service_locator.dart';
import 'package:routines_app/app/domain/entities/User.dart';
import 'package:routines_app/app/domain/entities/sync_observable.dart.dart';
import 'package:routines_app/app/domain/utils/app_assets.dart';
import 'package:routines_app/app/domain/utils/uuid.dart';
import 'package:routines_app/app/domain/widgets/blurredDialog/blurred_dialog_widget.dart';
import 'package:routines_app/app/services/generalService/general_service.dart';
import 'package:routines_app/app/services/generalService/i_general_service.dart';
import 'package:routines_app/app/services/navigation/navigation.dart';
import 'package:routines_app/app/widgets/drawer/drawer_widget.dart';

import '../../../services/local_storage/local_storage_service.dart';

class ScaffoldWidget extends StatefulWidget {
  final Widget body;
  final List<Widget> actions;
  final bool withDrawer;
  final String title;
  final Widget? bottomNavigationBar;
  final Widget? bottomSheet;
  final Widget? floatingActionButton;
  final bool pointOutScrapAction;
  final Function()? onBackButtonPressed;
  final PreferredSizeWidget? bottom;
  final bool centerTitle;
  final bool resizeToAvoidBottomInset;

  final FloatingActionButtonLocation? floatingActionButtonLocation;

  const ScaffoldWidget({
    super.key,
    required this.body,
    this.actions = const [],
    this.withDrawer = false,
    this.title = '',
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.pointOutScrapAction = true,
    this.onBackButtonPressed,
    this.floatingActionButtonLocation,
    this.bottomSheet,
    this.bottom,
    this.centerTitle = true,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  State<ScaffoldWidget> createState() => _ScaffoldWidgetState();
}

class _ScaffoldWidgetState extends State<ScaffoldWidget> {
  //final ILocalStorageService localStorage = Modular.get<ILocalStorageService>();
  //final IAppointmentUseCase appointmentUseCase =
  //    Modular.get<IAppointmentUseCase>();
  late BuildContext dialogContext;
  User? user;
  int syncCount = 0;
  SyncAvailabilityObservable syncAvailabilityObservable =
      SyncAvailabilityObservable();
  String syncAvailabilityCallbackKey =
      'k_scaffold_sync_availability_${UuidUtils.generateFourCharacterString()}';

  void updateSync(SyncValue value) {
    syncCount = value.tasks + value.goals + value.habits;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    syncCount = syncAvailabilityObservable.value.tasks +
        syncAvailabilityObservable.value.goals +
        syncAvailabilityObservable.value.habits;
    syncAvailabilityObservable.subscribe(SyncParamObservable(
      uuid: syncAvailabilityCallbackKey,
      callback: updateSync,
    ));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    getUser().then((user) {
      setState(() {
        this.user = user;
      });
    });
  }

  @override
  void dispose() {
    syncAvailabilityObservable.unsubscribe(syncAvailabilityCallbackKey);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: widget.withDrawer
          ? DrawerWidget(
              username: user?.name ?? '',
              email: user?.email ?? '',
              actions: [
                ListTile(
                  leading: const Icon(Icons.exit_to_app),
                  title: Text(
                    'Sair',
                  ),
                  onTap: () {
                    if (syncCount > 0) {
                      showRecordsExistToSyncModal();
                    } else {
                      showConfirmExitModal();
                    }
                  },
                ),
              ],
            )
          : null,
      appBar: AppBar(
        title: widget.title.isNotEmpty
            ? Text(
                widget.title,
              )
            : null,
        leadingWidth: getLeadingWidth(),
        actions: getActions(context),
        centerTitle: widget.centerTitle,
        leading: getLeading(),
        bottom: widget.bottom,
        backgroundColor: Theme.of(context).colorScheme.primary,
      ),
      body: widget.body,
      bottomNavigationBar: widget.bottomNavigationBar,
      bottomSheet: widget.bottomSheet,
      floatingActionButton: widget.floatingActionButton,
      floatingActionButtonLocation: widget.floatingActionButtonLocation,
      resizeToAvoidBottomInset: widget.resizeToAvoidBottomInset,
    );
  }

  getActions(BuildContext context) {
    List<Widget> currentActions = [
      ...widget.actions,
      if (syncCount > 0) getSyncAction(context),
      getDataAction(context),
    ];
    return currentActions;
  }

  getLeading() {
    if (widget.withDrawer) {
      return Builder(
        builder: (context) => GestureDetector(
          onTap: () {
            Scaffold.of(context).openDrawer();
          },
          child: Padding(
            padding: const EdgeInsets.all(7),
            child: Image.asset(
              AppAssets.images['icon']!,
            ),
          ),
        ),
      );
    }
    if (widget.onBackButtonPressed != null) {
      return IconButton(
        onPressed: widget.onBackButtonPressed,
        icon: Icon(
          Platform.isAndroid ? Icons.arrow_back : Icons.arrow_back_ios,
        ),
      );
    }
  }

  void logout() async {
    removeSync();
    //await appointmentUseCase.deleteDataToOffline();
    //await authUseCase.logout();
    ServiceLocator().get<IGeneralService>().deleteLocalData();
    final response = await LocalStorageService.instance.removeKeys();
    if (response) {
      Navigation.pushNamed('/login');
    }
  }

  void removeSync() async {
    //await localStorage.removeKey(AppConstants.LOCAL_STORAGE_LAST_SYNC_KEY);
  }

  Future<User?> getUser() async {
    return await LocalStorageService.instance.getUser();
  }

  getLeadingWidth() {
    if (widget.withDrawer) {
      return 100.0;
    }
    return null;
  }

  getComponentWidth() {
    const minWidth = 300;
    const maxWidth = 1200;
    const minComponentWidth = 100;
    const maxComponentWidth = 200;

    var ratio =
        (MediaQuery.of(context).size.width - minWidth) / (maxWidth - minWidth);
    var result = (1 - ratio) * (maxComponentWidth - minComponentWidth) +
        minComponentWidth;

    return result;
  }

  showRecordsExistToSyncModal() {
    blurredDialogWidget(
        contentPadding: const EdgeInsets.all(0),
        child: SizedBox(
          height: getComponentWidth(),
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(Icons.sync_problem_outlined,
                      color: Colors.red, size: 32),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Text(
                      'Existem registros para sincronizar. Deseja sincronizar?',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              showConfirmExitModal();
            },
            child: Text(
              'NÃO',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              Navigation.pushNamed('/sync');
            },
            child: Text(
              'SIM',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
        context: context,
        getDialogContext: (c) => dialogContext = c);
  }

  showConfirmExitModal() {
    blurredDialogWidget(
        contentPadding: const EdgeInsets.all(0),
        child: SizedBox(
          height: 120,
          child: Column(children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  const Icon(Icons.sentiment_dissatisfied_rounded,
                      color: Colors.orange, size: 32),
                  const SizedBox(height: 15),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: Text(
                      'Deseja realmente sair?',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),
          ]),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
            },
            child: Text(
              'NÃO',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              logout();
            },
            child: Text(
              'SIM',
              style: TextStyle(
                color: Theme.of(context).colorScheme.error,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
        context: context,
        getDialogContext: (c) => dialogContext = c);
  }

  getSyncAction(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Badge(
        position: BadgePosition.topStart(top: 2),
        onTap: () {
          Navigation.pushNamed('/sync');
        },
        showBadge: syncCount > 0,
        badgeContent: Text(
          '$syncCount',
          style: const TextStyle(color: Colors.white),
        ),
        badgeAnimation: const BadgeAnimation.fade(),
        badgeStyle: const BadgeStyle(
          padding: EdgeInsets.all(8),
        ),
        child: IconButton(
          splashRadius: 24,
          onPressed: () {
            Navigation.pushNamed('/sync');
          },
          icon: const Icon(
            Icons.cloud_upload_outlined,
            size: 32,
          ),
        ),
      ),
    );
  }

  getDataAction(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 5),
      child: IconButton(
        splashRadius: 24,
        onPressed: () {
          Navigation.pushNamed('/data');
        },
        icon: const Icon(
          Icons.cloud_download_outlined,
          size: 32,
        ),
      ),
    );
  }
}
