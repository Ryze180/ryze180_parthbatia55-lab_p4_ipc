import '../generated/l10n/app_localizations.dart';

// Textos traducidos para cada valor de los desplegables

String nombreTipoEntrada(AppLocalizations t, String clave) {
  switch (clave) {
    case 'vip':
      return t.ticketVip;
    case 'abono':
      return t.ticketPass;
    default:
      return t.ticketGeneral;
  }
}

String nombreZona(AppLocalizations t, String clave) {
  switch (clave) {
    case 'gradaA':
      return t.zoneStandA;
    case 'gradaB':
      return t.zoneStandB;
    case 'palco':
      return t.zoneBox;
    default:
      return t.zoneFloor;
  }
}
