import 'package:url_launcher/url_launcher.dart';

Future<void> openUrl(String url) async {
  await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
}

Future<void> sendMail({
  required String to,
  required String subject,
  required String body,
}) async {
  final uri = Uri.parse(
    'mailto:$to?subject=${Uri.encodeComponent(subject)}'
    '&body=${Uri.encodeComponent(body)}',
  );
  await launchUrl(uri);
}
