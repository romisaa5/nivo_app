import 'package:flutter_bloc/flutter_bloc.dart';

/// Cubit managing the active tab index in [MainShellView].
class MainShellCubit extends Cubit<int> {
  MainShellCubit() : super(0);

  static const int homeIndex = 0;
  static const int nevoIndex = 1;
  static const int growthIndex = 2;
  static const int plannerIndex = 3;
  static const int libraryIndex = 4;
  static const int profileIndex = 5;

  void selectTab(int index) {
    if (index < 0 || index > 5 || index == state) return;
    emit(index);
  }
}
