class ContactState {
  const ContactState({this.focus = 'Flutter App', this.emailCopied = false});

  final String focus;
  final bool emailCopied;

  ContactState copyWith({String? focus, bool? emailCopied}) {
    return ContactState(
      focus: focus ?? this.focus,
      emailCopied: emailCopied ?? this.emailCopied,
    );
  }
}
