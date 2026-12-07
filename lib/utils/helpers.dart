import 'package:url_launcher/url_launcher.dart' as launcher;
import 'package:url_launcher/url_launcher.dart';

/// Abre [uri] fuera de la app. Devuelve `false` si no se pudo abrir.
Future<bool> launchURL(Uri uri) async {
  try {
    return await launcher.launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  } catch (_) {
    return false;
  }
}

void mailTo() {
  final Uri uri = Uri(
    scheme: 'mailto',
    path: 'silviacebrianruiz@gmail.com',
    query: 'subject=${Uri.encodeComponent('Contacto desde la web')}',
  );
  launchURL(uri);
}

void linkedin() {
  final Uri uri = Uri(
      scheme: 'https', host: 'www.linkedin.com', path: '/in/silvia-cebrian-dev/');
  launchURL(uri);
}

void github() {
  final Uri uri =
      Uri(scheme: 'https', host: 'github.com', path: '/SilviaCebrian');
  launchURL(uri);
}

void telegram() {
//No se puede abrir chat directamente, lo caparon porque la peña metia scripts y tal.
  final Uri uri = Uri(scheme: 'https', host: 't.me', path: 'DRaGuNia');
  launchURL(uri);
}

void twitter() {
  //https://x.com/messages/compose?recipient_id=1547645779
  final Uri uri = Uri(
      scheme: 'https',
      host: 'x.com',
      path: '/messages/compose',
      queryParameters: {'recipient_id': '1547645779'});
  launchURL(uri);
}
