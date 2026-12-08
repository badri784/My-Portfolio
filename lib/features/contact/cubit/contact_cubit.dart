import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_info.dart';
import 'contact_state.dart';

class ContactCubit extends Cubit<ContactState> {
  ContactCubit() : super(const ContactState());

  void selectFocus(String focus) => emit(state.copyWith(focus: focus));

  Future<void> copyEmail() async {
    await Clipboard.setData(const ClipboardData(text: AppInfo.email));
    emit(state.copyWith(emailCopied: true));
    await Future.delayed(const Duration(seconds: 2));
    if (!isClosed) emit(state.copyWith(emailCopied: false));
  }
}
