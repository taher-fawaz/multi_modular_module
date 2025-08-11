import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:core/core.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_users.dart';

part 'user_list_event.dart';
part 'user_list_state.dart';

class UserListBloc extends Bloc<UserListEvent, UserListState> {
  final GetUsers getUsers;

  UserListBloc({
    required this.getUsers,
  }) : super(UserListInitial()) {
    on<UserListStarted>(_onUserListStarted);
    on<UserListRefreshed>(_onUserListRefreshed);
  }

  Future<void> _onUserListStarted(UserListStarted event, Emitter<UserListState> emit) async {
    emit(UserListLoading());
    await _fetchUsers(emit);
  }

  Future<void> _onUserListRefreshed(UserListRefreshed event, Emitter<UserListState> emit) async {
    emit(UserListLoading());
    await _fetchUsers(emit);
  }

  Future<void> _fetchUsers(Emitter<UserListState> emit) async {
    final result = await getUsers(NoParams());
    
    result.fold(
      (failure) => emit(UserListError(_mapFailureToMessage(failure))),
      (users) => emit(UserListLoaded(users)),
    );
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Server Failure';
      case NetworkFailure:
        return 'Network Failure';
      default:
        return 'Unexpected Error';
    }
  }
}