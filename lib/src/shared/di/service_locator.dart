import 'package:get_it/get_it.dart';
import 'package:counterapp/src/features/counter/cubit/counter_cubit.dart';
import 'package:counterapp/src/shared/theme/cubit/theme_cubit.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerLazySingleton<CounterCubit>(() => CounterCubit());
  getIt.registerLazySingleton<ThemeCubit>(() => ThemeCubit());
}
