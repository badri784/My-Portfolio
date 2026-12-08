import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/constants/app_info.dart';
import '../../../core/theme/app_palette.dart';
import '../../../core/utils/url_helper.dart';
import '../../../core/widgets/app_button.dart';
import '../cubit/contact_cubit.dart';
import '../cubit/contact_state.dart';

/// Opens the visitor's mail app with a pre-filled message (no backend needed).
class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  static const _focuses = [
    'Flutter App',
    'Full-time Role',
    'Freelance',
    'Collaboration',
  ];

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _brief = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _brief.dispose();
    super.dispose();
  }

  void _submit(String focus) {
    if (!_formKey.currentState!.validate()) return;
    sendMail(
      to: AppInfo.email,
      subject: '[$focus] Inquiry from ${_name.text.trim()}',
      body: '${_brief.text.trim()}\n\n— ${_name.text.trim()} (${_email.text.trim()})',
    );
  }

  InputDecoration _decoration(AppPalette p, String hint) {
    OutlineInputBorder border(Color c) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: c),
        );
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(color: p.textMuted.withValues(alpha: 0.7), fontSize: 14),
      filled: true,
      fillColor: p.background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      enabledBorder: border(p.border),
      focusedBorder: border(p.primary),
      errorBorder: border(Colors.redAccent),
      focusedErrorBorder: border(Colors.redAccent),
    );
  }

  Widget _label(AppPalette p, String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text,
            style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w600)),
      );

  @override
  Widget build(BuildContext context) {
    final p = context.palette;

    return Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.border),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            LayoutBuilder(builder: (context, c) {
              final nameField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label(p, 'Your Name'),
                  TextFormField(
                    controller: _name,
                    decoration: _decoration(p, 'e.g. Sara Ali'),
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),
                ],
              );
              final emailField = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _label(p, 'Email Address'),
                  TextFormField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: _decoration(p, 'sara@company.com'),
                    validator: (v) => (v == null || !v.contains('@'))
                        ? 'Enter a valid email'
                        : null,
                  ),
                ],
              );
              if (c.maxWidth < 460) {
                return Column(children: [
                  nameField,
                  const SizedBox(height: 16),
                  emailField,
                ]);
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: nameField),
                  const SizedBox(width: 14),
                  Expanded(child: emailField),
                ],
              );
            }),
            const SizedBox(height: 20),
            _label(p, 'Project Focus'),
            BlocBuilder<ContactCubit, ContactState>(
              buildWhen: (a, b) => a.focus != b.focus,
              builder: (context, state) {
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final f in _focuses)
                      _FocusChip(
                        label: f,
                        selected: state.focus == f,
                        onTap: () => context.read<ContactCubit>().selectFocus(f),
                      ),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            _label(p, 'Project Brief'),
            TextFormField(
              controller: _brief,
              minLines: 4,
              maxLines: 6,
              decoration: _decoration(
                p,
                'Tell me about your idea, timeline and target platform...',
              ),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Required' : null,
            ),
            const SizedBox(height: 22),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              runSpacing: 14,
              spacing: 14,
              children: [
                Text(
                  'Opens your mail app with the message ready',
                  style: TextStyle(color: p.textMuted, fontSize: 12.5),
                ),
                BlocBuilder<ContactCubit, ContactState>(
                  buildWhen: (a, b) => a.focus != b.focus,
                  builder: (context, state) => AppButton(
                    label: 'Send Inquiry',
                    icon: Icons.send_rounded,
                    onPressed: () => _submit(state.focus),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FocusChip extends StatelessWidget {
  const _FocusChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.palette;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? p.inverse : p.background,
          border: Border.all(color: selected ? p.inverse : p.border),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? p.onInverse : p.text,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
