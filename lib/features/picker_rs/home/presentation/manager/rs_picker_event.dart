part of 'rs_picker_bloc.dart';

sealed class RsPickerEvent extends Equatable {
  const RsPickerEvent();
}

 class PickerWaitEvent extends RsPickerEvent{
  @override
  List<Object?> get props => [];
}

class PickerSuccessEvent extends RsPickerEvent{
  @override
  List<Object?> get props => [];
}

