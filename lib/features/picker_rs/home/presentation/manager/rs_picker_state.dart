part of 'rs_picker_bloc.dart';

sealed class RsPickerState extends Equatable {}

final class HomeInitial extends RsPickerState {
  @override
  List<Object?> get props => [];
}

final class RsPickerWaitLoading extends RsPickerState {
  @override
  List<Object?> get props => [];
}

final class RsPickerWaitSuccess extends RsPickerState {
  final List<RsPickerModel> pickers;

  RsPickerWaitSuccess({
    required this.pickers,
  });

  @override
  List<Object?> get props => [pickers];
}

final class RsPickerWaitFailure extends RsPickerState {
  final Failure failure;

  RsPickerWaitFailure({required this.failure});

  @override
  List<Object?> get props => [failure];
}
