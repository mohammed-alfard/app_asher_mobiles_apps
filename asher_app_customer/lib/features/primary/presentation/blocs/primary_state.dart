part of 'primary_bloc.dart';

sealed class PrimaryState extends Equatable {
    final int tabIndex;
  const PrimaryState({required this.tabIndex});

  @override
  List<Object> get props => [tabIndex];
}

final class PrimaryInitial extends PrimaryState {
  const PrimaryInitial({required super.tabIndex});
}
