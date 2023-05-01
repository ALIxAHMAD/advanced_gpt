import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'promets_state.dart';

class PrometsCubit extends Cubit<PrometsState> {
  PrometsCubit() : super(PrometsInitial());
}
