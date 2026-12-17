import 'package:intl/intl.dart';

/// Taux indicatif de conversion USD/XOF consulté le 17 décembre 2026.
const double usdToXofRate = 613.495;

int usdToFcfa(double amountUsd) => (amountUsd * usdToXofRate).round();

String formatFcfa(num amount) => '${NumberFormat.decimalPattern('fr_FR').format(amount)} FCFA';
