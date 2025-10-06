import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:makalatura/core/services/version_checker/version_checker_service.dart';
import 'package:makalatura/core/services/version_checker/version_model.dart';

part 'splash_event.dart';
part 'splash_state.dart';
part 'splash_bloc.freezed.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final VersionCheckerService _versionChecker;

  SplashBloc({required VersionCheckerService versionChecker})
    : _versionChecker = versionChecker,
      super(const SplashState.initial()) {
    on<_CheckVersion>(_checkVersion);
  }

  Future<void> _checkVersion(
    _CheckVersion event,
    Emitter<SplashState> emit,
  ) async {
    try {
      emit(const SplashState.loading());

      final (result, message) = await _versionChecker.checkVersion();

      switch (result) {
        case VersionCheckResult.compatible:
          emit(const SplashState.success());
          break;
        case VersionCheckResult.needsUpdate:
          emit(SplashState.updateRequired(message));
          break;
        case VersionCheckResult.error:
          emit(SplashState.error(message));
          break;
      }
    } catch (e) {
      emit(SplashState.error(e.toString()));
    }
  }
}
