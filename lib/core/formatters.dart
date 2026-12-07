// Small helpers to show numbers and dates the same way everywhere.

/// Formats a rupee amount, for example 2500 -> "Rs 2,500".
String formatLkr(num amount) {
  final whole = amount.round().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < whole.length; i++) {
    final fromEnd = whole.length - i;
    buffer.write(whole[i]);
    if (fromEnd > 1 && fromEnd % 3 == 1) buffer.write(',');
  }
  return 'Rs $buffer';
}

const _months = [
  'Jan',
  'Feb',
  'Mar',
  'Apr',
  'May',
  'Jun',
  'Jul',
  'Aug',
  'Sep',
  'Oct',
  'Nov',
  'Dec',
];

/// Formats a date and time, for example "14 Dec, 09:00".
String formatDateTime(DateTime when) {
  final hh = when.hour.toString().padLeft(2, '0');
  final mm = when.minute.toString().padLeft(2, '0');
  return '${when.day} ${_months[when.month - 1]}, $hh:$mm';
}
