// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Wildlog';

  @override
  String get loadingSemanticLabel => 'Cargando';

  @override
  String get retryButtonLabel => 'Reintentar';

  @override
  String get doneButtonLabel => 'Listo';

  @override
  String get notFoundTitle => 'Página no encontrada';

  @override
  String get notFoundMessage => 'La página que buscas no existe.';

  @override
  String get goHomeButtonLabel => 'Ir al inicio';

  @override
  String get startupErrorMessage =>
      'La aplicación no pudo iniciarse. Ciérrala e inténtalo de nuevo.';

  @override
  String get errorScreenMessage =>
      'Algo salió mal en esta pantalla. Vuelve atrás e inténtalo de nuevo.';

  @override
  String get networkErrorNoConnection =>
      'Sin conexión. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get networkErrorTimeout =>
      'La solicitud tardó demasiado. Inténtalo de nuevo.';

  @override
  String get networkErrorUnauthorized =>
      'Tu sesión ha caducado. Vuelve a iniciar sesión.';

  @override
  String get networkErrorForbidden => 'No tienes permiso para hacer eso.';

  @override
  String get networkErrorNotFound => 'No encontramos lo que buscabas.';

  @override
  String get networkErrorRequestRejected =>
      'No se pudo completar la solicitud.';

  @override
  String get networkErrorServer =>
      'Algo salió mal en nuestro servidor. Inténtalo más tarde.';

  @override
  String get networkErrorBadResponse =>
      'Recibimos una respuesta inesperada. Inténtalo de nuevo.';

  @override
  String get networkErrorCancelled => 'La solicitud se canceló.';

  @override
  String get networkErrorBadCertificate =>
      'No se pudo establecer una conexión segura.';

  @override
  String get networkErrorUnexpected => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get languageName => 'Español';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get settingsOpenTooltip => 'Abrir ajustes';

  @override
  String get settingsThemeSection => 'Tema';

  @override
  String get settingsThemeSystem => 'Predeterminado del sistema';

  @override
  String get settingsThemeLight => 'Claro';

  @override
  String get settingsThemeDark => 'Oscuro';

  @override
  String get settingsLanguageSection => 'Idioma';

  @override
  String get settingsLanguageSystem => 'Predeterminado del sistema';

  @override
  String get settingsErrorStorage =>
      'No se pudieron guardar tus ajustes. Inténtalo de nuevo.';

  @override
  String get settingsErrorCorruptedData =>
      'No se pudieron leer tus ajustes guardados; se usan los predeterminados.';

  @override
  String get offlineDataSection => 'Datos sin conexión';

  @override
  String get offlineDataDescription =>
      'Las copias guardadas permiten mostrar tus últimos datos cuando no tienes conexión. Borrarlas libera espacio; la próxima vez que estés sin conexión esos datos no estarán disponibles.';

  @override
  String get offlineDataClearButton => 'Borrar datos sin conexión';

  @override
  String get offlineDataCleared => 'Datos sin conexión borrados.';

  @override
  String get offlineDataClearFailed =>
      'No se pudieron borrar todos los datos sin conexión. Inténtalo de nuevo.';

  @override
  String get homeViewSemanticLabel => 'Mostrar parques como';

  @override
  String get homeViewMap => 'Mapa';

  @override
  String get homeViewList => 'Lista';

  @override
  String parkStatusCount(String status, int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$status: $countString';
  }

  @override
  String get parkStatusCompleted => 'Completado';

  @override
  String get parkStatusMostlyComplete => 'Casi completo';

  @override
  String get parkStatusNeedToGoBack => 'Hay que volver';

  @override
  String get parkStatusNotVisited => 'Sin visitar';

  @override
  String get parkStatusSection => 'Tu estado';

  @override
  String parkEstablished(DateTime year) {
    final intl.DateFormat yearDateFormat = intl.DateFormat.y(localeName);
    final String yearString = yearDateFormat.format(year);

    return 'Creado en $yearString';
  }

  @override
  String parkBestMonths(String months) {
    return 'Mejores meses: $months';
  }

  @override
  String get parkNotFound => 'Este parque no está en Wildlog.';

  @override
  String get parkErrorCatalogUnavailable =>
      'Wildlog no pudo leer su lista de parques.';

  @override
  String get parkErrorCatalogCorrupted =>
      'La lista de parques de Wildlog está dañada.';

  @override
  String get parkErrorStorage =>
      'No se pudieron leer ni guardar los estados de tus parques en este dispositivo.';

  @override
  String get parkErrorCorruptedProgress =>
      'No se pudieron leer tus estados guardados. Al elegir un estado se vuelven a guardar.';

  @override
  String get parkMapSemanticLabel =>
      'Mapa de parques. Usa la lista para abrir uno.';

  @override
  String get parkMapOffMap => 'Fuera del mapa';

  @override
  String get parkOpenHint => 'Abre el parque';

  @override
  String parkListSubtitle(String regions, String status) {
    return '$regions · $status';
  }

  @override
  String parksCountNumber(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString';
  }

  @override
  String parksCompletedOfTotal(int total) {
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '/ $totalString';
  }

  @override
  String get parksCompletedCaption => 'parques completados';

  @override
  String parksCompletedSemanticLabel(int completed, int total) {
    final intl.NumberFormat completedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String completedString = completedNumberFormat.format(completed);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$completedString de $totalString parques completados';
  }
}
