part of 'primary_bloc.dart';

sealed class PrimaryEvent extends Equatable {
  const PrimaryEvent();

  @override
  List<Object> get props => [];
}

class TabChangeEvent extends PrimaryEvent {
  final int tabIndex;

 const TabChangeEvent({required this.tabIndex});
}
