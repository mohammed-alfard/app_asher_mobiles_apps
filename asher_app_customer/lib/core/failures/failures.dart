import 'package:asher_app_customer/generated/l10n.dart';
import 'package:equatable/equatable.dart';


class Failure extends Equatable {
  final String message;

  Failure({
    String? message,
  }) : message = message ?? S.current.error;

  @override
  String toString() => message;

  @override
  List<Object?> get props => [message];
}
