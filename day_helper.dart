String getTodayIndonesianDay() {
  const days = [
    'Senin',
    'Selasa',
    'Rabu',
    'Kamis',
    'Jumat',
    'Sabtu',
    'Minggu',
  ];
  final weekday = DateTime.now().weekday;
  final dayName = days[weekday - 1];
  if (dayName == 'Sabtu' || dayName == 'Minggu') {
    return 'Senin';
  }
  return dayName;
}