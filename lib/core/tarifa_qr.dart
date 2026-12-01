/// Tarifa que cobra la plataforma por los pagos con QR.
///
/// Se le cobra al cliente encima del total. La venta se sigue registrando por
/// el total sin la tarifa, porque esa parte se la queda la plataforma: así la
/// caja y el reporte de ventas no se inflan.
const double kTarifaQr = 0.015;

/// Cómo se muestra el porcentaje en los botones.
const String kTarifaQrTexto = '1,5 %';

/// Lo que hay que cobrarle al cliente: total + 1,5 %, redondeado hacia arriba
/// al peso para no quedar cortos.
double totalConTarifaQr(double total) => (total * (1 + kTarifaQr)).ceilToDouble();
