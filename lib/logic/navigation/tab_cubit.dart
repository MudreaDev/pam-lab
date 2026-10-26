import 'package:flutter_bloc/flutter_bloc.dart';

enum AppTab { home, catalog, favorites }

/// Tab-ul activ din bara de navigare de jos.
class TabCubit extends Cubit<AppTab> {
  TabCubit() : super(AppTab.home);

  void select(AppTab tab) => emit(tab);
}
