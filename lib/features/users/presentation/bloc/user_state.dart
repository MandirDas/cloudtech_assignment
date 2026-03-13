part of 'user_bloc.dart';

abstract class UserState extends Equatable {
  const UserState();
  
  @override
  List<Object> get props => [];
}

class UserInitial extends UserState {}

class UserLoading extends UserState {}

class UserLoaded extends UserState {
  final List<User> allUsers;
  final List<User> displayedUsers;
  final String searchQuery;

  const UserLoaded({
    required this.allUsers,
    required this.displayedUsers,
    this.searchQuery = '',
  });

  @override
  List<Object> get props => [allUsers, displayedUsers, searchQuery];

  UserLoaded copyWith({
    List<User>? allUsers,
    List<User>? displayedUsers,
    String? searchQuery,
  }) {
    return UserLoaded(
      allUsers: allUsers ?? this.allUsers,
      displayedUsers: displayedUsers ?? this.displayedUsers,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class UserError extends UserState {
  final String message;

  const UserError({required this.message});

  @override
  List<Object> get props => [message];
}
