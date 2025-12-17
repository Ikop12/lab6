import 'package:equatable/equatable.dart';
import '../models/launch_model.dart';

abstract class SpaceXState extends Equatable {
  const SpaceXState();
  
  @override
  List<Object> get props => [];
}

class SpaceXInitial extends SpaceXState {}

class SpaceXLoading extends SpaceXState {}

class SpaceXLoaded extends SpaceXState {
  final List<Launch> launches;

  const SpaceXLoaded({required this.launches});
  
  @override
  List<Object> get props => [launches];
}

class SpaceXError extends SpaceXState {
  final String message;

  const SpaceXError({required this.message});
  
  @override
  List<Object> get props => [message];
}