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
  String get okButtonLabel => 'Aceptar';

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
  String get parkStatusCompleted => 'Completado';

  @override
  String get parkStatusMostlyComplete => 'Casi completo';

  @override
  String get parkStatusNeedToGoBack => 'Hay que volver';

  @override
  String get parkStatusNotVisited => 'Sin visitar';

  @override
  String get parkStatusMostlyCompleteShort => 'Casi';

  @override
  String get parkStatusNeedToGoBackShort => 'Volver';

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
  String get parkReadMore => 'Leer más';

  @override
  String get parkReadLess => 'Leer menos';

  @override
  String parkPhotoCredit(String credit) {
    return 'Foto: $credit';
  }

  @override
  String get parkFactRank => 'Puesto';

  @override
  String get parkFactOrder => 'Visita n.º';

  @override
  String get parkFactVisits => 'Visitas';

  @override
  String get parkFactDays => 'Días';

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
      'Mapa de parques. Para abrir un parque, usa las tarjetas de estado que hay encima del mapa.';

  @override
  String get parkMapOffMap => 'Fuera del mapa';

  @override
  String get parkOpenHint => 'Abre el parque';

  @override
  String get parkStatusCardHint => 'Muestra estos parques';

  @override
  String get parkStatusListEmpty => 'Ningún parque tiene este estado.';

  @override
  String parkListSubtitle(String regions, String status) {
    return '$regions ·  $status';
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
  String get visitsSection => 'Tus visitas';

  @override
  String get visitsEmpty => 'Aún no hay visitas.';

  @override
  String get visitAddButton => 'Anotar una visita';

  @override
  String get visitNewTitle => 'Añadir visita';

  @override
  String get visitEditTitle => 'Editar visita';

  @override
  String get visitArriveLabel => 'Llegada';

  @override
  String get visitLeaveLabel => 'Salida';

  @override
  String visitDate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String visitDates(DateTime first, DateTime last) {
    final intl.DateFormat firstDateFormat = intl.DateFormat.yMMMd(localeName);
    final String firstString = firstDateFormat.format(first);
    final intl.DateFormat lastDateFormat = intl.DateFormat.yMMMd(localeName);
    final String lastString = lastDateFormat.format(last);

    return '$firstString a $lastString';
  }

  @override
  String get visitWithLabel => 'Con';

  @override
  String get visitCompanionHint => 'Añade un nombre';

  @override
  String get visitAddCompanion => 'Añadir persona';

  @override
  String visitRemoveTooltip(String name) {
    return 'Quitar $name';
  }

  @override
  String get visitStayedAtLabel => 'Alojamiento';

  @override
  String get visitActivitiesLabel => 'Actividades';

  @override
  String get visitActivityHint => 'Añade una actividad';

  @override
  String get visitActivityLinkHint => 'Enlace de AllTrails';

  @override
  String get visitActivityLinkInvalid => 'Eso no es un enlace de AllTrails.';

  @override
  String get visitAddActivity => 'Añadir actividad';

  @override
  String get visitNotesLabel => 'Notas';

  @override
  String get visitAlbumLabel => 'Enlace de álbum de Google Fotos';

  @override
  String get visitAlbumInvalid =>
      'Eso no es un enlace de álbum de Google Fotos.';

  @override
  String get visitTextInvalid => 'Es demasiado largo.';

  @override
  String get visitStampLabel => 'Sello del pasaporte';

  @override
  String get visitMagnetLabel => 'Imán';

  @override
  String get visitSaveButton => 'Guardar';

  @override
  String get visitDeleteButton => 'Eliminar visita';

  @override
  String get visitDeleteTitle => '¿Eliminar esta visita?';

  @override
  String get visitDeleteMessage =>
      'También se eliminan sus notas, personas y actividades.';

  @override
  String get visitCancelButton => 'Cancelar';

  @override
  String get visitNotFound => 'Esta visita no está en Wildlog.';

  @override
  String get visitErrorStorage =>
      'No se pudieron leer ni guardar tus visitas en este dispositivo.';

  @override
  String get visitErrorCorrupted =>
      'No se pudieron leer tus visitas guardadas.';

  @override
  String get visitOpenHint => 'Abre la visita';

  @override
  String visitWithNames(String names) {
    return 'Con $names';
  }

  @override
  String get homeCountryLabel => 'País';

  @override
  String statsNumber(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString';
  }

  @override
  String statsDistanceNumber(double value) {
    final intl.NumberFormat valueNumberFormat =
        intl.NumberFormat.decimalPatternDigits(
          locale: localeName,
          decimalDigits: 1,
        );
    final String valueString = valueNumberFormat.format(value);

    return '$valueString';
  }

  @override
  String statsVisitsLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'visitas',
      one: 'visita',
    );
    return '$_temp0';
  }

  @override
  String statsDaysLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días en parques',
      one: 'día en parques',
    );
    return '$_temp0';
  }

  @override
  String statsNightsLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'noches',
      one: 'noche',
    );
    return '$_temp0';
  }

  @override
  String statsStampsLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sellos del pasaporte',
      one: 'sello del pasaporte',
    );
    return '$_temp0';
  }

  @override
  String statsMagnetsLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'imanes',
      one: 'imán',
    );
    return '$_temp0';
  }

  @override
  String statsHikesLabel(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'rutas registradas',
      one: 'ruta registrada',
    );
    return '$_temp0';
  }

  @override
  String get statsMilesLabel => 'millas recorridas';

  @override
  String get statsKilometersLabel => 'km recorridos';

  @override
  String get statsFeetLabel => 'pies de desnivel';

  @override
  String get statsMetersLabel => 'metros de desnivel';

  @override
  String get statsMilestonesSection => 'Logros';

  @override
  String statsMilestoneParks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString parques',
      one: 'Primer parque',
    );
    return '$_temp0';
  }

  @override
  String statsMilestoneEveryPark(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Los $countString parques';
  }

  @override
  String get statsMilestoneLower48 => '48 contiguos completos';

  @override
  String get statsMilestoneAlaska => 'Alaska completa';

  @override
  String get statsMilestoneIslands => 'Islas completas';

  @override
  String statsMilestoneEveryParkCompleted(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Los $countString completos';
  }

  @override
  String statsMilestoneStamps(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString sellos';
  }

  @override
  String statsMilestoneMagnets(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString imanes';
  }

  @override
  String statsMilestoneNights(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '$countString noches';
  }

  @override
  String statsMilestoneToGo(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Faltan $countString';
  }

  @override
  String get statsMilestoneEarned => 'Conseguido';

  @override
  String get statsYearsSection => 'Año a año';

  @override
  String statsYearHeading(int year) {
    return '$year';
  }

  @override
  String statsYearNewParksLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'parques nuevos',
      one: 'parque nuevo',
    );
    return '$_temp0';
  }

  @override
  String get statsNoVisits => 'Registra una visita y su año aparecerá aquí.';

  @override
  String get statsPassportTitle => 'Parques nacionales';

  @override
  String statsPassportSince(int year) {
    return 'Desde $year';
  }

  @override
  String statsPassportDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'días',
      one: 'día',
    );
    return '$_temp0';
  }

  @override
  String statsPassportStamps(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'sellos',
      one: 'sello',
    );
    return '$_temp0';
  }

  @override
  String statsPassportDaysSince(int count, int year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countString días',
      one: '1 día',
    );
    return '$_temp0 en parques nacionales desde $year';
  }

  @override
  String statsYearMore(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString';
  }

  @override
  String get statsYearSeeAll => 'Ver todos';

  @override
  String statsYearSeeAllLabel(int count, int year) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return 'Ver los $countString parques nuevos de $year';
  }

  @override
  String get statsYearHide => 'Ocultar los parques nuevos';

  @override
  String get statsShareMap => 'Compartir mapa';

  @override
  String statsShareText(int visited, int total) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$visitedString de $totalString parques, registrados con Wildlog';
  }

  @override
  String get statsShareUnavailable => 'No se puede compartir aquí.';

  @override
  String statsPosterParksVisited(int visited, int total) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);

    return '$visitedString de $totalString parques';
  }

  @override
  String get parksVisitedCaption => 'parques visitados';

  @override
  String parksVisitedSemanticLabel(int visited, int total, double share) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$visitedString de $totalString parques visitados, $shareString';
  }

  @override
  String parksShare(double share) {
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$shareString';
  }

  @override
  String parkStatusCountShare(String status, int count, double share) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$status: $countString, $shareString';
  }

  @override
  String get tabMap => 'Mapa';

  @override
  String get tabRanking => 'Clasificación';

  @override
  String get parkPickerTitle => '¿Qué parque visitaste?';

  @override
  String get parkPickerSearch => 'Buscar parques';

  @override
  String get parkPickerEmpty => 'Ningún parque tiene ese nombre.';

  @override
  String get statsSection => 'Tus estadísticas';

  @override
  String get tabCalendar => 'Calendario';

  @override
  String calendarMonth(DateTime month) {
    final intl.DateFormat monthDateFormat = intl.DateFormat.yMMMM(localeName);
    final String monthString = monthDateFormat.format(month);

    return '$monthString';
  }

  @override
  String calendarMonthEmpty(String month) {
    return '$month, sin visitas';
  }

  @override
  String calendarWeekday(DateTime day) {
    final intl.DateFormat dayDateFormat = intl.DateFormat('EEEEE', localeName);
    final String dayString = dayDateFormat.format(day);

    return '$dayString';
  }

  @override
  String calendarDate(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.yMMMMEEEEd(
      localeName,
    );
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String calendarDayVisits(String date, String parks) {
    return '$date: $parks';
  }

  @override
  String calendarToday(String day) {
    return 'Hoy, $day';
  }

  @override
  String calendarMoreParks(int count) {
    final intl.NumberFormat countNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String countString = countNumberFormat.format(count);

    return '+$countString';
  }

  @override
  String get calendarYearLabel => 'Año';

  @override
  String calendarNoVisits(String year) {
    return 'No hay visitas registradas en $year.';
  }

  @override
  String get rankingYourTitle => 'Tu clasificación';

  @override
  String get rankingEmpty =>
      'Aquí aparecen los parques en los que has estado. Marca el estado de un parque o registra una visita para añadir uno.';

  @override
  String get rankingUnlock => 'Desbloquear para cambiar el orden';

  @override
  String get rankingLock => 'Bloquear el orden';

  @override
  String rankingRankNumber(int rank) {
    final intl.NumberFormat rankNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rankString = rankNumberFormat.format(rank);

    return '$rankString';
  }

  @override
  String rankingRankLabel(int rank) {
    final intl.NumberFormat rankNumberFormat = intl.NumberFormat.decimalPattern(
      localeName,
    );
    final String rankString = rankNumberFormat.format(rank);

    return 'Puesto $rankString';
  }

  @override
  String rankingRowVisits(String regions, int visits, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      visits,
      locale: localeName,
      other: '$visits visitas',
      one: '1 visita',
    );
    String _temp1 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days días',
      one: '1 día',
    );
    return '$regions ·  $_temp0 ·  $_temp1';
  }

  @override
  String get rankingErrorStorage =>
      'Wildlog no pudo leer ni guardar tu clasificación.';

  @override
  String get rankingErrorCorrupted =>
      'No se pudo leer tu clasificación guardada. Tu próximo cambio la sustituirá.';

  @override
  String get parkDesignationNationalPark => 'National Park';

  @override
  String parkDesignationNationalParkName(String name) {
    return '$name National Park';
  }

  @override
  String get parkDesignationPreserve => 'National Park & Preserve';

  @override
  String parkDesignationPreserveName(String name) {
    return '$name National Park & Preserve';
  }

  @override
  String get parkDesignationOf => 'National Park of';

  @override
  String parkDesignationOfName(String name) {
    return 'National Park of $name';
  }

  @override
  String get parkDesignationStateParks => 'National and State Parks';

  @override
  String parkDesignationStateParksName(String name) {
    return '$name National and State Parks';
  }

  @override
  String get parkDesignationReserve => 'National Park Reserve';

  @override
  String parkDesignationReserveName(String name) {
    return '$name National Park Reserve';
  }

  @override
  String get parkDesignationAndReserve => 'National Park and Reserve';

  @override
  String parkDesignationAndReserveName(String name) {
    return '$name National Park and Reserve';
  }

  @override
  String get ticketParkLabel => 'Parque';

  @override
  String ticketDateButton(String label, String date) {
    return '$label, $date';
  }

  @override
  String get parkMapRegionAlaska => 'Alaska';

  @override
  String get parkMapRegionHawaii => 'Hawái';

  @override
  String get parkMapRegionAmericanSamoa => 'Samoa Americana';

  @override
  String get parkMapRegionVirginIslands => 'Islas Vírgenes';

  @override
  String parkMapRegionVisited(int visited, int total, double share) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    return '$visitedString/$totalString · $shareString';
  }

  @override
  String parkMapRegionLabel(
    String region,
    int visited,
    int total,
    double share,
  ) {
    final intl.NumberFormat visitedNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String visitedString = visitedNumberFormat.format(visited);
    final intl.NumberFormat totalNumberFormat =
        intl.NumberFormat.decimalPattern(localeName);
    final String totalString = totalNumberFormat.format(total);
    final intl.NumberFormat shareNumberFormat =
        intl.NumberFormat.percentPattern(localeName);
    final String shareString = shareNumberFormat.format(share);

    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: 'parques visitados',
      one: 'parque visitado',
    );
    return '$region: $visitedString de $totalString $_temp0, $shareString';
  }

  @override
  String parkMapOpenPark(String park) {
    return 'Abrir $park';
  }

  @override
  String get planNextTime => 'La próxima vez';

  @override
  String get planToSee => 'Por ver';

  @override
  String get planNextTimePrompt => 'Añade qué hacer la próxima vez';

  @override
  String get planToSeePrompt => 'Añade lo que quieres ver';

  @override
  String get planEditHint => 'Edita tu plan';

  @override
  String get planErrorStorage =>
      'No se han podido leer o guardar tus planes en este dispositivo.';

  @override
  String get planErrorCorrupted =>
      'No se han podido leer tus planes guardados.';

  @override
  String trailDay(DateTime date) {
    final intl.DateFormat dateDateFormat = intl.DateFormat.MMMd(localeName);
    final String dateString = dateDateFormat.format(date);

    return '$dateString';
  }

  @override
  String trailRange(DateTime first, DateTime last) {
    final intl.DateFormat firstDateFormat = intl.DateFormat.MMMd(localeName);
    final String firstString = firstDateFormat.format(first);
    final intl.DateFormat lastDateFormat = intl.DateFormat.MMMd(localeName);
    final String lastString = lastDateFormat.format(last);

    return '$firstString – $lastString';
  }

  @override
  String trailSameMonth(
    DateTime first,
    DateTime lastDay,
    DateTime firstDay,
    DateTime last,
  ) {
    final intl.DateFormat firstDateFormat = intl.DateFormat.MMMd(localeName);
    final String firstString = firstDateFormat.format(first);
    final intl.DateFormat lastDayDateFormat = intl.DateFormat.d(localeName);
    final String lastDayString = lastDayDateFormat.format(lastDay);
    final intl.DateFormat firstDayDateFormat = intl.DateFormat.d(localeName);
    final String firstDayString = firstDayDateFormat.format(firstDay);
    final intl.DateFormat lastDateFormat = intl.DateFormat.MMMd(localeName);
    final String lastString = lastDateFormat.format(last);

    return '$firstDayString – $lastString';
  }

  @override
  String trailYears(String first, String last) {
    return '$first–$last';
  }

  @override
  String trailDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String trailYearAndDays(String years, String days) {
    return '$years  •  $days';
  }

  @override
  String trailStayedAt(String place) {
    return 'Alojamiento: $place';
  }
}
