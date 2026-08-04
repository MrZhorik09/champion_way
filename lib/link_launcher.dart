import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

const MethodChannel _channel = MethodChannel('app/launch');

/// Надёжно открывает ссылку: на Android — прямой системный intent,
/// на вебе и как запасной путь — url_launcher (несколько режимов).
Future<bool> openExternalUrl(String url) async {
  final u = url.trim();
  final uri = Uri.tryParse(u);
  if (uri == null) return false;

  // Веб: открыть новую вкладку.
  if (kIsWeb) {
    try {
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  // Android/натив: прямой ACTION_VIEW intent — самый надёжный способ.
  try {
    final ok = await _channel.invokeMethod<bool>('openUrl', {'url': u});
    if (ok == true) return true;
  } catch (_) {
    // канал недоступен — идём в запасной путь
  }

  // Запасной путь через url_launcher.
  for (final mode in const [
    LaunchMode.externalApplication,
    LaunchMode.platformDefault,
    LaunchMode.inAppBrowserView,
  ]) {
    try {
      if (await launchUrl(uri, mode: mode)) return true;
    } catch (_) {
      // пробуем следующий режим
    }
  }
  return false;
}
