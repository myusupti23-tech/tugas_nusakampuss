import '../../domain/models/announcement.dart';
import '../../domain/models/course.dart';
import '../../domain/models/task.dart';

class CampusService {
  Future<List<Course>> fetchCourses() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final raw = [
      {
        'id': 'c1',
        'name': 'Pemrograman Mobile',
        'lecturer': 'Dosen Pengampu A',
        'room': 'Lab Komputer 2',
        'day': 'Senin',
        'timeRange': '08:00 - 10:30',
      },
      {
        'id': 'c2',
        'name': 'Sistem Terdistribusi',
        'lecturer': 'Dosen Pengampu B',
        'room': 'Ruang 304',
        'day': 'Senin',
        'timeRange': '13:00 - 15:30',
      },
      {
        'id': 'c3',
        'name': 'Rekayasa Perangkat Lunak',
        'lecturer': 'Dosen Pengampu C',
        'room': 'Ruang 201',
        'day': 'Selasa',
        'timeRange': '09:00 - 11:30',
      },
      {
        'id': 'c4',
        'name': 'Sistem Informasi Geografis',
        'lecturer': 'Dosen Pengampu D',
        'room': 'Lab GIS',
        'day': 'Rabu',
        'timeRange': '10:00 - 12:30',
      },
      {
        'id': 'c5',
        'name': 'Basis Data Lanjut',
        'lecturer': 'Dosen Pengampu E',
        'room': 'Lab Basis Data',
        'day': 'Kamis',
        'timeRange': '08:30 - 11:00',
      },
      {
        'id': 'c6',
        'name': 'Etika Profesi & Kewirausahaan',
        'lecturer': 'Dosen Pengampu F',
        'room': 'Aula Lt. 2',
        'day': 'Jumat',
        'timeRange': '13:30 - 15:30',
      },
    ];
    return raw.map(Course.fromJson).toList();
  }

  Future<List<Task>> fetchTasks() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final raw = [
      {
        'id': 't1',
        'title': 'Implementasi Arsitektur MVVM & ListenableBuilder',
        'courseName': 'Pemrograman Mobile',
        'deadline': 'Besok, 23:59',
        'isCompleted': false,
      },
      {
        'id': 't2',
        'title': 'Laporan Analisis Konsistensi Data',
        'courseName': 'Sistem Terdistribusi',
        'deadline': 'Jumat, 17:00',
        'isCompleted': false,
      },
      {
        'id': 't3',
        'title': 'Diagram Use Case & Sequence Aplikasi Kampus',
        'courseName': 'Rekayasa Perangkat Lunak',
        'deadline': 'Senin depan, 20:00',
        'isCompleted': true,
      },
    ];
    return raw.map(Task.fromJson).toList();
  }

  Future<List<Announcement>> fetchAnnouncements() async {
    await Future.delayed(const Duration(milliseconds: 500));
    final raw = [
      {
        'id': 'a1',
        'title': 'Jadwal Pengumpulan Proyek Akhir Semester',
        'content':
            'Pastikan repository GitHub dan dokumentasi proyek sudah lengkap sebelum batas waktu pengumpulan.',
        'date': '05 Des 2026',
        'category': 'Akademik',
      },
      {
        'id': 'a2',
        'title': 'Workshop Flutter & Cloud Architecture',
        'content':
            'Terbuka untuk seluruh mahasiswa fakultas teknik. Pendaftaran dibuka di portal kemahasiswaan.',
        'date': '08 Des 2026',
        'category': 'Event',
      },
      {
        'id': 'a3',
        'title': 'Pemeliharaan Server Portal Akademik',
        'content':
            'Akses SIAKAD akan mengalami jeda singkat pada Minggu pukul 00:00 - 02:00 WIB.',
        'date': '06 Des 2026',
        'category': 'Sistem',
      },
    ];
    return raw.map(Announcement.fromJson).toList();
  }
}