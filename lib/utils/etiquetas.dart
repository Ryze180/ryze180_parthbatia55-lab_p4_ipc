// Textos que se muestran para cada valor de los desplegables

String nombreTipoEntrada(String clave) {
  switch (clave) {
    case 'vip':
      return 'VIP';
    case 'abono':
      return 'Abono 3 días';
    default:
      return 'General';
  }
}

String nombreZona(String clave) {
  switch (clave) {
    case 'gradaA':
      return 'Grada A';
    case 'gradaB':
      return 'Grada B';
    case 'palco':
      return 'Palco';
    default:
      return 'Pista';
  }
}
