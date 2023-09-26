import 'dart:async';

abstract class IServiceLocator {
  T get<T extends Object>();

  void registerLazySingleton<T extends Object>(T Function() factoryFunc);

  void registerFactory<T extends Object>(T Function() factoryFunc);

  void unregister<T extends Object>({
    Object? instance,
    String? instanceName,
    FutureOr Function(T)? disposingFunction,
  });

  void resetLazySingleton<T extends Object>({
    T? instance,
    String? instanceName,
    FutureOr Function(T)? disposingFunction,
  });
}
