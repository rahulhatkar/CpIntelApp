import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'features/counter/data/datasources/counter_local_datasource.dart';
import 'features/counter/data/repositories/counter_repository_impl.dart';
import 'features/counter/domain/repositories/counter_repository.dart';
import 'features/counter/domain/usecases/decrement_counter.dart';
import 'features/counter/domain/usecases/increment_counter.dart';
import 'features/counter/domain/usecases/reset_counter.dart';
import 'features/counter/presentation/bloc/counter_bloc.dart';
import 'features/counter/presentation/pages/counter_page.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  if (getIt.isRegistered<CounterRepository>()) return;

  getIt.registerLazySingleton<CounterLocalDataSource>(
    CounterLocalDataSourceImpl.new,
  );
  getIt.registerLazySingleton<CounterRepository>(
    () => CounterRepositoryImpl(getIt<CounterLocalDataSource>()),
  );
  getIt.registerLazySingleton(
    () => IncrementCounter(getIt<CounterRepository>()),
  );
  getIt.registerLazySingleton(
    () => DecrementCounter(getIt<CounterRepository>()),
  );
  getIt.registerLazySingleton(() => ResetCounter(getIt<CounterRepository>()));
  getIt.registerFactory(
    () => CounterBloc(
      incrementCounter: getIt<IncrementCounter>(),
      decrementCounter: getIt<DecrementCounter>(),
      resetCounter: getIt<ResetCounter>(),
    ),
  );
}

class CpIntelApp extends StatelessWidget {
  const CpIntelApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<CounterBloc>(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'CpIntel',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        home: const CounterPage(),
      ),
    );
  }
}
