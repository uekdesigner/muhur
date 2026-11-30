import 'package:flutter/services.dart';

/// Android otomatik doldurma ayarı: MÜHÜR'ün telefonun doldurma hizmeti
/// olarak seçili olup olmadığı, açma (sistem penceresi) ve kapatma.
class AutofillSettings {
  AutofillSettings._();

  static const _ch = MethodChannel('com.muhur.app/autofillSettings');

  /// [supported]: Android 8 ve sonrası. [enabled]: MÜHÜR seçili.
  static Future<({bool supported, bool enabled})> status() async {
    try {
      final m = await _ch.invokeMapMethod<String, Object?>('status');
      return (
        supported: m?['supported'] == true,
        enabled: m?['enabled'] == true,
      );
    } catch (_) {
      return (supported: false, enabled: false);
    }
  }

  /// Sistemin "doldurma hizmeti seç" penceresini açar; sonunda MÜHÜR
  /// seçili mi döner.
  static Future<bool> enable() async {
    try {
      return await _ch.invokeMethod<bool>('enable') ?? false;
    } catch (_) {
      return false;
    }
  }

  /// MÜHÜR'ü doldurma hizmeti olmaktan çıkarır; hâlâ seçili mi döner.
  static Future<bool> disable() async {
    try {
      return await _ch.invokeMethod<bool>('disable') ?? false;
    } catch (_) {
      return false;
    }
  }
}
