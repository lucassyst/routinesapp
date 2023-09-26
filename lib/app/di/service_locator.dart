import 'dart:async';

import 'package:get_it/get_it.dart';

import 'i_service_locator.dart';

mixin ControllerDisposeMixin<T extends Object> {
  IServiceLocator get serviceLocator => ServiceLocator();

  void dispose() {
    serviceLocator.resetLazySingleton<T>();
    
  }
}

class Controller<T extends Object> {
  IServiceLocator get serviceLocator => ServiceLocator();

  const Controller();

  void dispose() {
    serviceLocator.resetLazySingleton<T>();
  }
}

class ServiceLocator implements IServiceLocator {
  static final ServiceLocator _instance = ServiceLocator._internal();

  factory ServiceLocator() {
    return _instance;
  }

  ServiceLocator._internal();

  final GetIt _getIt = GetIt.instance;

  @override
  T get<T extends Object>() {
    return _getIt.get<T>();
  }

  @override
  void registerLazySingleton<T extends Object>(T Function() factoryFunc) {
    _getIt.registerLazySingleton<T>(factoryFunc);
  }

  @override
  void registerFactory<T extends Object>(T Function() factoryFunc) {
    _getIt.registerFactory<T>(factoryFunc);
  }

  @override
  void unregister<T extends Object>({
    Object? instance,
    String? instanceName,
    FutureOr Function(T)? disposingFunction,
  }) {
    _getIt.unregister<T>(
        instance: instance,
        instanceName: instanceName,
        disposingFunction: disposingFunction);
  }

  @override
  void resetLazySingleton<T extends Object>(
      {T? instance,
      String? instanceName,
      FutureOr Function(T p1)? disposingFunction}) {
    _getIt.resetLazySingleton<T>(
        instance: instance,
        instanceName: instanceName,
        disposingFunction: disposingFunction);
  }
}
