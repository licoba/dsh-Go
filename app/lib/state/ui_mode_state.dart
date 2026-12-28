import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The app now has one interface, the native Flutter shell.
class UiModeState {
  const UiModeState({this.loaded = true});
  final bool loaded;
  bool get web => false;
}

class UiModeController extends Notifier<UiModeState> {
  @override
  UiModeState build() => const UiModeState();
}

final uiModeProvider = NotifierProvider<UiModeController, UiModeState>(UiModeController.new);
