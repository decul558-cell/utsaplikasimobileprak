import '../models/user_model.dart';
import '../models/ticket_model.dart';
import '../models/comment_model.dart';
import '../models/notification_model.dart';

// ─────────────── DUMMY USERS ───────────────
final List<UserModel> dummyUsers = [
  UserModel(
    id: 'u1',
    name: 'Rizky Pratama',
    email: 'rizky@kampus.ac.id',
    role: 'user',
    department: 'Teknik Informatika',
  ),
  UserModel(
    id: 'u2',
    name: 'Dewi Sartika',
    email: 'dewi@kampus.ac.id',
    role: 'user',
    department: 'Sistem Informasi',
  ),
  UserModel(
    id: 'u3',
    name: 'Fajar Nugroho',
    email: 'fajar@helpdesk.ac.id',
    role: 'helpdesk',
    department: 'IT Support',
  ),
  UserModel(
    id: 'u4',
    name: 'Siti Rahayu',
    email: 'siti@helpdesk.ac.id',
    role: 'helpdesk',
    department: 'IT Support',
  ),
  UserModel(
    id: 'u5',
    name: 'Admin Sistem',
    email: 'admin@kampus.ac.id',
    role: 'admin',
    department: 'IT Division',
  ),
];

// ─────────────── DUMMY TICKETS ───────────────
List<TicketModel> dummyTickets = [
  TicketModel(
    id: 'tk001a',
    title: 'Laptop tidak bisa menyala setelah update',
    description:
        'Laptop di lab komputer B tidak bisa dinyalakan setelah melakukan update Windows semalam. Layar menjadi hitam saat booting.',
    status: 'open',
    category: 'Hardware',
    priority: 'high',
    createdBy: 'u1',
    createdAt: DateTime.now().subtract(const Duration(hours: 4)),
  ),
  TicketModel(
    id: 'tk002b',
    title: 'Koneksi VPN kampus terputus-putus',
    description:
        'VPN kampus sering disconnect setiap 10-15 menit, sangat mengganggu saat mengakses jurnal dan database kampus dari rumah.',
    status: 'in_progress',
    category: 'Jaringan',
    priority: 'medium',
    createdBy: 'u1',
    assignedTo: 'u3',
    createdAt: DateTime.now().subtract(const Duration(days: 1, hours: 2)),
  ),
  TicketModel(
    id: 'tk003c',
    title: 'Scanner tidak terdeteksi di PC admin',
    description:
        'Scanner Canon di ruang administrasi tidak terdeteksi setelah penggantian PC baru. Driver sudah diinstall namun tetap tidak muncul.',
    status: 'resolved',
    category: 'Hardware',
    priority: 'medium',
    createdBy: 'u2',
    assignedTo: 'u3',
    createdAt: DateTime.now().subtract(const Duration(days: 3)),
    updatedAt: DateTime.now().subtract(const Duration(hours: 6)),
  ),
  TicketModel(
    id: 'tk004d',
    title: 'Akun email kampus tidak bisa login',
    description:
        'Tidak bisa masuk ke email kampus (@kampus.ac.id), muncul pesan "Invalid credentials" padahal password sudah benar dan baru diganti.',
    status: 'closed',
    category: 'Akun & Akses',
    priority: 'high',
    createdBy: 'u1',
    assignedTo: 'u4',
    createdAt: DateTime.now().subtract(const Duration(days: 5)),
    updatedAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
  TicketModel(
    id: 'tk005e',
    title: 'Proyektor ruang kelas C3 tidak ada sinyal',
    description:
        'Proyektor di ruang C3 tidak menampilkan gambar dari laptop. Sudah dicoba dengan berbagai kabel dan laptop berbeda.',
    status: 'open',
    category: 'Hardware',
    priority: 'critical',
    createdBy: 'u2',
    createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
  ),
  TicketModel(
    id: 'tk006f',
    title: 'Software SPSS tidak bisa diaktivasi',
    description:
        'Lisensi SPSS Statistics di laboratorium statistik sudah expired. Mahasiswa tidak bisa menggunakan untuk keperluan analisis data skripsi.',
    status: 'in_progress',
    category: 'Software',
    priority: 'high',
    createdBy: 'u2',
    assignedTo: 'u4',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
];

// ─────────────── DUMMY COMMENTS ───────────────
List<CommentModel> dummyComments = [
  CommentModel(
    id: 'c1',
    ticketId: 'tk002b',
    userId: 'u3',
    userName: 'Fajar Nugroho',
    userRole: 'helpdesk',
    message:
        'Sudah kami cek dari sisi server VPN. Ada indikasi overload pada gateway. Sedang dalam proses konfigurasi ulang.',
    createdAt: DateTime.now().subtract(const Duration(hours: 18)),
  ),
  CommentModel(
    id: 'c2',
    ticketId: 'tk002b',
    userId: 'u1',
    userName: 'Rizky Pratama',
    userRole: 'user',
    message: 'Oke, terima kasih infonya. Ditunggu perbaikannya ya 🙏',
    createdAt: DateTime.now().subtract(const Duration(hours: 16)),
  ),
  CommentModel(
    id: 'c3',
    ticketId: 'tk002b',
    userId: 'u3',
    userName: 'Fajar Nugroho',
    userRole: 'helpdesk',
    message:
        'Update: Gateway sudah dikonfigurasi ulang. Mohon dicoba kembali dan informasikan jika masih ada masalah.',
    createdAt: DateTime.now().subtract(const Duration(hours: 8)),
  ),
  CommentModel(
    id: 'c4',
    ticketId: 'tk003c',
    userId: 'u3',
    userName: 'Fajar Nugroho',
    userRole: 'helpdesk',
    message:
        'Driver Canon sudah berhasil diinstall ulang dengan versi terbaru. Scanner sudah terdeteksi dan berfungsi normal.',
    createdAt: DateTime.now().subtract(const Duration(hours: 6)),
  ),
];

// ─────────────── DUMMY NOTIFICATIONS ───────────────
List<NotificationModel> dummyNotifications = [
  NotificationModel(
    id: 'n1',
    ticketId: 'tk002b',
    userId: 'u1',
    title: 'Tiket Diperbarui',
    message: 'Status tiket "Koneksi VPN kampus" berubah menjadi In Progress',
    type: 'status_update',
    isRead: false,
    createdAt: DateTime.now().subtract(const Duration(hours: 18)),
  ),
  NotificationModel(
    id: 'n2',
    ticketId: 'tk003c',
    userId: 'u2',
    title: 'Tiket Selesai',
    message: 'Tiket "Scanner tidak terdeteksi" telah diselesaikan oleh helpdesk',
    type: 'resolved',
    isRead: false,
    createdAt: DateTime.now().subtract(const Duration(hours: 6)),
  ),
  NotificationModel(
    id: 'n3',
    ticketId: 'tk002b',
    userId: 'u1',
    title: 'Komentar Baru',
    message: 'Fajar Nugroho membalas tiket "Koneksi VPN kampus"',
    type: 'new_comment',
    isRead: true,
    createdAt: DateTime.now().subtract(const Duration(hours: 8)),
  ),
  NotificationModel(
    id: 'n4',
    ticketId: 'tk006f',
    userId: 'u2',
    title: 'Tiket Ditugaskan',
    message: 'Tiket Anda "Software SPSS" telah ditugaskan ke Siti Rahayu',
    type: 'assigned',
    isRead: true,
    createdAt: DateTime.now().subtract(const Duration(days: 1)),
  ),
];

// ─────────────── CURRENT USER ───────────────
UserModel currentUser = dummyUsers[0]; // default login sebagai 'user'
