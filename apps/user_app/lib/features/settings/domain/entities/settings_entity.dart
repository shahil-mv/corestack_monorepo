import 'package:equatable/equatable.dart';

class SettingsEntity extends Equatable {
  final String id;

  const SettingsEntity({required this.id});

  @override
  List<Object?> get props => [id];
}
