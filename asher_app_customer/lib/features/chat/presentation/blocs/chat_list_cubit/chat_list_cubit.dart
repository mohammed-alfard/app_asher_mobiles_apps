import 'dart:async';

import 'package:asher_app_customer/features/chat/data/models/chat_list_model.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'chat_list_state.dart';

class ChatListCubit extends Cubit<ChatListState> {
   StreamSubscription? _chatsSubscription;
  ChatListCubit() : super(ChatListInitial());
}
