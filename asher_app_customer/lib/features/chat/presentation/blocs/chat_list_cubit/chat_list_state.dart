part of 'chat_list_cubit.dart';

sealed class ChatListState extends Equatable {
  const ChatListState();

  @override
  List<Object> get props => [];
}

final class ChatListInitial extends ChatListState {}

class ChatLoading extends ChatListState {}

class ChatLoaded extends ChatListState {
  final List<ChatListModel> chats;
  final String? searchQuery;
  final List<ChatListModel>? filteredChats;

  const ChatLoaded({
    required this.chats,
    this.searchQuery,
    this.filteredChats,
  });

  @override
  List<Object> get props => [chats, searchQuery ?? '', filteredChats ?? []];

  List<ChatListModel> get displayChats =>
      filteredChats ?? chats;
}

class ChatError extends ChatListState {
  final String message;

  const ChatError({required this.message});

  @override
  List<Object> get props => [message];
}