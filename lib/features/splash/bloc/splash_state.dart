part of 'splash_bloc.dart';

@freezed
class SplashState with _$SplashState {
  const factory SplashState.initial() = _Initial;
  const factory SplashState.loading() = _Loading;
  const factory SplashState.success() = _Success;
  const factory SplashState.updateRequired(String message) = _UpdateRequired;
  const factory SplashState.error(String message) = _Error;
}
