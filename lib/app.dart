import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'domain/repositories/store_repository.dart';
import 'logic/catalog/catalog_cubit.dart';
import 'logic/favorites/favorites_cubit.dart';
import 'logic/home/home_cubit.dart';
import 'logic/navigation/tab_cubit.dart';
import 'presentation/screens/root_screen.dart';
import 'presentation/widgets/network_media_scope.dart';

class GemStoreApp extends StatelessWidget {
  const GemStoreApp({super.key, required this.repository, this.loadNetworkMedia = true});

  final StoreRepository repository;
  final bool loadNetworkMedia;

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: repository,
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => TabCubit()),
          BlocProvider(create: (_) => HomeCubit(repository)..load()),
          BlocProvider(create: (_) => CatalogCubit(repository)..load()),
          BlocProvider(create: (_) => FavoritesCubit(repository)..load()),
        ],
        child: MaterialApp(
          title: 'GemStore',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(),
          builder: (context, child) => NetworkMediaScope(enabled: loadNetworkMedia, child: child!),
          home: const RootScreen(),
        ),
      ),
    );
  }
}
