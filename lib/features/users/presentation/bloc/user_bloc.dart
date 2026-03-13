import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../data/models/user_model.dart';
import '../../data/repositories/user_repository.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final UserRepository repository;

  UserBloc({required this.repository}) : super(UserInitial()) {
    on<FetchUsers>(_onFetchUsers);
    on<RefreshUsers>(_onRefreshUsers);
    on<SearchUsers>(_onSearchUsers);
  }

  Future<void> _onFetchUsers(FetchUsers event, Emitter<UserState> emit) async {
    emit(UserLoading());
    try {
      final users = await repository.getUsers();
      emit(UserLoaded(allUsers: users, displayedUsers: users));
    } catch (e) {
      emit(UserError(message: e.toString()));
    }
  }

  Future<void> _onRefreshUsers(RefreshUsers event, Emitter<UserState> emit) async {
    // If we're already loaded, we don't necessarily want to show the full screen loading
    // but we can if we want to. For pull-to-refresh, standard behavior is keeping the list 
    // and showing the refresh indicator.
    // However, for simplicity and proper state handling:
    try {
      final users = await repository.getUsers();
      // Restore previous search query if we are in loaded state
      String currentQuery = '';
      if (state is UserLoaded) {
        currentQuery = (state as UserLoaded).searchQuery;
      }
      
      final displayedUsers = currentQuery.isEmpty 
          ? users 
          : _filterUsers(users, currentQuery);

      emit(UserLoaded(
        allUsers: users, 
        displayedUsers: displayedUsers,
        searchQuery: currentQuery,
      ));
    } catch (e) {
      // If refresh fails, we could just show a snackbar (side-effect), 
      // but emitting error will replace the list with error view. 
      // For this assignment, emitting error is fine to show explicit error state.
      emit(UserError(message: e.toString()));
    }
  }

  void _onSearchUsers(SearchUsers event, Emitter<UserState> emit) {
    if (state is UserLoaded) {
      final currentState = state as UserLoaded;
      final query = event.query;
      
      final filteredUsers = _filterUsers(currentState.allUsers, query);
      
      emit(currentState.copyWith(
        displayedUsers: filteredUsers,
        searchQuery: query,
      ));
    }
  }

  List<User> _filterUsers(List<User> users, String query) {
    if (query.isEmpty) return users;
    return users.where((user) {
      return user.name.toLowerCase().contains(query.toLowerCase()) ||
             user.email.toLowerCase().contains(query.toLowerCase());
    }).toList();
  }
}
