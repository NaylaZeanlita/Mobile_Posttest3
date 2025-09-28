import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(PerpustakaanApp());
}

class PerpustakaanApp extends StatelessWidget {
  const PerpustakaanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perpustakaan UNMUL',
      theme: ThemeData(
        primarySwatch: Colors.grey,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        colorScheme: ColorScheme.light(
          primary: Color.fromARGB(255, 145, 145, 145),
          secondary: Color.fromARGB(255, 145, 145, 145),
        ),
      ),
      home: LandingPage(),
      routes: {
        '/home': (context) => HomePage(),
        '/buku': (context) => KelolaBuku(),
        '/tambah-buku': (context) => TambahBuku(),
        '/lihat-buku': (context) => LihatBuku(),
        '/anggota': (context) => KelolaAnggota(),
        '/tambah-anggota': (context) => TambahAnggota(),
        '/lihat-anggota': (context) => LihatAnggota(),
        '/peminjaman': (context) => MenuPeminjaman(),
        '/pinjam-buku': (context) => PeminjamanBuku(),
        '/kembalikan-buku': (context) => PengembalianBuku(),
        '/bukuTamu': (context) => KelolaTamu(),
        '/tambah-tamu': (context) => TambahTamu(),
        '/lihat-tamu': (context) => LihatTamu()
      },
    );
  }
}

// Warna konsisten
const abuLogo = Color.fromARGB(255, 107, 107, 107);
const abuColor = Color.fromARGB(255, 145, 145, 145);
const abuMudaColor = Color.fromARGB(255, 191, 190, 190);
const abuBackground = Color.fromARGB(255, 250, 250, 250);

// Custom Header Widget yang bisa digunakan di semua halaman
class CustomHeader extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const CustomHeader({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(0, 23, 0, 0),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFC3C3C3),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          if (showBackButton)
            IconButton(
              icon: Icon(Icons.arrow_back, color: abuColor),
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
            ),
          Container(
            margin: EdgeInsets.fromLTRB(25, 0, 0, 0),
            padding: EdgeInsets.all(8),
            height: 30,
            width: 30,
            decoration: BoxDecoration(
              color: abuColor,
              borderRadius: BorderRadius.circular(8),
            ),
            // child: Icon(Icons.menu_book, color: Colors.white, size: 24),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PERPUSTAKAAN UNMUL',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(title, style: TextStyle(fontSize: 14, color: abuColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: abuBackground,
      body: Center(
        child: Column(
          children: [
            Container(
              height: MediaQuery.of(context).size.height * 0.2,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [abuColor, abuMudaColor],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 30,
                    right: 20,
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 40,
                    left: 30,
                    child: Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: abuColor,
                            borderRadius: BorderRadius.circular(20),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 10,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Content Section
            Container(
              padding: EdgeInsets.all(30),
              child: Column(
                children: [
                  // Title Section
                  Text(
                    'SISTEM MANAJEMEN',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      letterSpacing: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    'PERPUSTAKAAN UNMUL',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      letterSpacing: 1.2,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: _fitur(
                          icon: Icons.my_library_books,
                          title: 'Kelola Buku',
                          description: 'Manajemen daftar buku perpustakaan',
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: _fitur(
                          icon: Icons.people,
                          title: 'Kelola Anggota',
                          description: 'Sistem keanggotaan perpustakaan',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Row(
                    children: [
                      Expanded(
                        child: _fitur(
                          icon: Icons.swap_horiz,
                          title: 'Peminjaman',
                          description: 'Sistem peminjaman & pengembalian',
                        ),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: _fitur(
                          icon: Icons.book,
                          title: 'Buku Tamu',
                          description: 'Manajemen tamu perpustakaan',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 60,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushReplacementNamed(context, '/home');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: abuColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        elevation: 5,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.login, color: Colors.white, size: 24),
                          SizedBox(width: 10),
                          Text(
                            'MASUK',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: abuMudaColor.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: abuColor, size: 20),
                        SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Universitas Mulawarman - Sistem Manajemen Perpustakaan',
                            style: TextStyle(
                              fontSize: 12,
                              color: abuColor,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _fitur({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 5, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: abuMudaColor.withValues(alpha: 0.3),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: abuColor, size: 24),
          ),
          SizedBox(height: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 5),
          Text(
            description,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[600],
              height: 1.2,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Menu Utama', showBackButton: true, onBackPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 30),
                    MenuButton(
                      icon: Icons.my_library_books,
                      title: 'Kelola Buku',
                      subtitle: 'Tambah dan lihat daftar buku',
                      onPressed: () => Navigator.pushNamed(context, '/buku'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.people,
                      title: 'Kelola Anggota',
                      subtitle: 'Tambah dan lihat daftar anggota',
                      onPressed: () => Navigator.pushNamed(context, '/anggota'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.swap_horiz,
                      title: 'Peminjaman & Pengembalian',
                      subtitle: 'Pinjam dan kembalikan buku',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/peminjaman'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.book,
                      title: 'Buku Tamu',
                      subtitle: 'Tambah dan lihat tamu perpustakaan',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/bukuTamu'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.exit_to_app,
                      title: 'Keluar',
                      subtitle: 'Tutup aplikasi',
                      onPressed: () => _showExitDialog(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: Icon(Icons.exit_to_app, color: abuColor, size: 48),
          title: Text('Keluar Aplikasi', style: TextStyle(color: abuColor)),
          content: Text('Apakah Anda yakin ingin menutup aplikasi?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Batal', style: TextStyle(color: abuColor)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                _exitApplication(context);
              },
              child: Text('Ya', style: TextStyle(color: abuColor)),
            ),
          ],
        );
      },
    );
  }

  void _exitApplication(BuildContext context) {
    Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => ExitPage()),
      (Route<dynamic> route) => false,
    );
  }
}

class ExitPage extends StatefulWidget {
  const ExitPage({super.key});

  @override
  ExitPageState createState() => ExitPageState();
}

class ExitPageState extends State<ExitPage> {
  @override
  void initState() {
    super.initState();
    _startExitTimer();
  }

  _startExitTimer() async {
    await Future.delayed(Duration(seconds: 3));
    SystemNavigator.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.library_books, size: 100, color: abuColor),
            SizedBox(height: 20),
            Text(
              'TERIMA KASIH',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: abuColor,
              ),
            ),
            Text(
              'TELAH MENGGUNAKAN',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: abuColor,
              ),
            ),
            Text(
              'SISTEM PERPUSTAKAAN UNMUL',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: abuColor,
              ),
            ),
            SizedBox(height: 50),
            CircularProgressIndicator(color: abuColor),
            SizedBox(height: 20),
            Text(
              'Aplikasi akan tertutup...',
              style: TextStyle(fontSize: 14, color: abuColor),
            ),
          ],
        ),
      ),
    );
  }
}

class KelolaBuku extends StatelessWidget {
  const KelolaBuku({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Kelola Buku'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 20),
                    MenuButton(
                      icon: Icons.add_circle,
                      title: 'Tambah Buku',
                      subtitle: 'Tambah buku baru ke perpustakaan',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/tambah-buku'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.list,
                      title: 'Lihat Semua Buku',
                      subtitle: 'Tampilkan daftar semua buku',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/lihat-buku'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.arrow_back,
                      title: 'Kembali ke Menu Utama',
                      subtitle: '',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TambahBuku extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  TambahBuku({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Tambah Buku'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'ID Buku *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.book, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'ID Buku harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Judul Buku *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.title, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Judul Buku harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Pengarang (opsional)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Jumlah Halaman (opsional)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(
                            Icons.format_list_numbered,
                            color: abuColor,
                          ),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        keyboardType: TextInputType.number,
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Genre (opsional)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.category, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                      ),
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _showSuccessDialog(context);
                                }
                              },
                              icon: Icon(Icons.add, color: Colors.black),
                              label: Text(
                                'TAMBAH BUKU',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Icons.cancel, color: Colors.black),
                              label: Text(
                                'BATAL',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: Icon(Icons.check_circle, color: abuColor, size: 48),
          title: Text('Berhasil', style: TextStyle(color: abuColor)),
          content: Text('Buku berhasil ditambahkan!'),
          actions: [
            TextButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.check, color: abuColor),
              label: Text('OK', style: TextStyle(color: abuColor)),
            ),
          ],
        );
      },
    );
  }
}

class LihatBuku extends StatelessWidget {
  const LihatBuku({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Daftar Buku'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color(0xFFC3C3C3),
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      leading: Icon(Icons.book, color: abuColor),
                      title: Text(
                        'BK00${index + 1}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Judul          : Buku ${index + 1}'),
                          Text('Pengarang : Penulis ${index + 1}'),
                          Text('Halaman    : ${200 + (index * 50)}'),
                          Text('Genre         : Umum'),
                        ],
                      ),
                      trailing: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: index % 2 == 0 ? abuColor : abuLogo,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          index % 2 == 0 ? 'Tersedia' : 'Dipinjam',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class KelolaAnggota extends StatelessWidget {
  const KelolaAnggota({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Kelola Anggota'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 20),
                    MenuButton(
                      icon: Icons.person_add,
                      title: 'Tambah Anggota',
                      subtitle: 'Daftarkan anggota baru',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/tambah-anggota'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.people_outline,
                      title: 'Lihat Semua Anggota',
                      subtitle: 'Tampilkan daftar semua anggota',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/lihat-anggota'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.arrow_back,
                      title: 'Kembali ke Menu Utama',
                      subtitle: '',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TambahAnggota extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();
  TambahAnggota({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Tambah Anggota'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'NIM *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.badge, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'NIM harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Nama Anggota *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Nama Anggota harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Jurusan *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.school, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Jurusan harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Email (opsional)',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.email, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _showSuccessDialog(context);
                                }
                              },
                              icon: Icon(Icons.person_add, color: Colors.black),
                              label: Text(
                                'TAMBAH ANGGOTA',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Icons.cancel, color: Colors.black),
                              label: Text(
                                'BATAL',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: Icon(Icons.check_circle, color: abuColor, size: 48),
          title: Text('Berhasil', style: TextStyle(color: abuColor)),
          content: Text('Anggota berhasil ditambahkan!'),
          actions: [
            TextButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.check, color: abuColor),
              label: Text('OK', style: TextStyle(color: abuColor)),
            ),
          ],
        );
      },
    );
  }
}

class LihatAnggota extends StatelessWidget {
  const LihatAnggota({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Daftar Anggota'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color(0xFFC3C3C3),
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      leading: Icon(Icons.person, color: abuColor),
                      title: Text(
                        '23000000${index + 1}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Nama      : Anggota ${index + 1}'),
                          Text('Jurusan  : jurusan ${index + 1}'),
                          Text('Email      : anggota${index + 1}@unmul.ac.id'),
                          Text('Buku Dipinjam : $index'),
                        ],
                      ),
                      trailing: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: index == 0
                              ? abuMudaColor
                              : index == 1
                              ? abuColor
                              : abuLogo,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          index == 0
                              ? 'Baru'
                              : index == 1
                              ? 'Biasa'
                              : 'Aktif',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MenuPeminjaman extends StatelessWidget {
  const MenuPeminjaman({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Peminjaman & Pengembalian'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 20),
                    MenuButton(
                      icon: Icons.book_online,
                      title: 'Pinjam Buku',
                      subtitle: 'Peminjaman buku',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/pinjam-buku'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.assignment_return,
                      title: 'Kembalikan Buku',
                      subtitle: 'Pengembalian buku',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/kembalikan-buku'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.arrow_back,
                      title: 'Kembali ke Menu Utama',
                      subtitle: '',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class PeminjamanBuku extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  PeminjamanBuku({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Pinjam Buku'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'ID Buku *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.book, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'ID Buku harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'NIM Anggota *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'NIM Anggota harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _showSuccessDialog(context);
                                }
                              },
                              icon: Icon(
                                Icons.bookmark_add,
                                color: Colors.black,
                              ),
                              label: Text(
                                'PINJAM BUKU',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Icons.cancel, color: Colors.black),
                              label: Text(
                                'BATAL',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: Icon(Icons.check_circle, color: abuColor, size: 48),
          title: Text('Berhasil', style: TextStyle(color: abuColor)),
          content: Text('Buku berhasil dipinjam!'),
          actions: [
            TextButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.check, color: abuColor),
              label: Text('OK', style: TextStyle(color: abuColor)),
            ),
          ],
        );
      },
    );
  }
}

class PengembalianBuku extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  PengembalianBuku({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Kembalikan Buku'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'ID Buku *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.book, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'ID Buku harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'NIM Anggota *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'NIM Anggota harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _showSuccessDialog(context);
                                }
                              },
                              icon: Icon(
                                Icons.assignment_returned,
                                color: Colors.black,
                              ),
                              label: Text(
                                'KEMBALIKAN BUKU',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Icons.cancel, color: Colors.black),
                              label: Text(
                                'BATAL',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: Icon(Icons.check_circle, color: abuColor, size: 48),
          title: Text('Berhasil', style: TextStyle(color: abuColor)),
          content: Text('Buku berhasil dikembalikan!'),
          actions: [
            TextButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.check, color: abuColor),
              label: Text('OK', style: TextStyle(color: abuColor)),
            ),
          ],
        );
      },
    );
  }
}

class KelolaTamu extends StatelessWidget {
  const KelolaTamu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Kelola Buku Tamu'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(height: 20),
                    MenuButton(
                      icon: Icons.person_add,
                      title: 'Tambah Tamu',
                      subtitle: 'Daftarkan tamu',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/tambah-tamu'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.people_outline,
                      title: 'Lihat Tamu',
                      subtitle: 'Tampilkan daftar semua tamu',
                      onPressed: () =>
                          Navigator.pushNamed(context, '/lihat-tamu'),
                    ),
                    SizedBox(height: 15),
                    MenuButton(
                      icon: Icons.arrow_back,
                      title: 'Kembali ke Menu Utama',
                      subtitle: '',
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class TambahTamu extends StatelessWidget {
  final _formKey = GlobalKey<FormState>();

  TambahTamu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Tambah Tamu'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Nama Tamu *',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Nama Tamu harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Jurusan*',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.school, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Jurusan harus diisi';
                          }
                          return null;
                        },
                      ),
                      SizedBox(height: 15),
                      TextFormField(
                        decoration: InputDecoration(
                          labelText: 'Tanggal',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.date_range, color: abuColor),
                          labelStyle: TextStyle(color: abuColor),
                        ),
                        keyboardType: TextInputType.emailAddress,
                      ),
                      SizedBox(height: 30),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  _showSuccessDialog(context);
                                }
                              },
                              icon: Icon(Icons.person_add, color: Colors.black),
                              label: Text(
                                'TAMBAH TAMU',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () => Navigator.pop(context),
                              icon: Icon(Icons.cancel, color: Colors.black),
                              label: Text(
                                'BATAL',
                                style: TextStyle(color: Colors.black),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: abuMudaColor,
                                padding: EdgeInsets.symmetric(vertical: 15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: Icon(Icons.check_circle, color: abuColor, size: 48),
          title: Text('Berhasil', style: TextStyle(color: abuColor)),
          content: Text('Tamu berhasil ditambahkan!'),
          actions: [
            TextButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
              icon: Icon(Icons.check, color: abuColor),
              label: Text('OK', style: TextStyle(color: abuColor)),
            ),
          ],
        );
      },
    );
  }
}

class LihatTamu extends StatelessWidget {
  const LihatTamu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: null,
      body: Column(
        children: [
          CustomHeader(title: 'Daftar Tamu'),
          Expanded(
            child: Container(
              color: abuBackground,
              child: ListView.builder(
                padding: EdgeInsets.all(10),
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color(0xFFC3C3C3),
                    margin: EdgeInsets.symmetric(vertical: 5),
                    child: ListTile(
                      leading: Icon(Icons.person, color: abuColor),
                      title: Text(
                        'TA00${index + 1}',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Nama    : tamu ${index + 1}'),
                          Text('Jurusan : jurusan ${index + 1}'),
                          Text('Tanggal : tanggal ${index + 1}')
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Custom Widget untuk Menu Button
class MenuButton extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onPressed;
  final Color backgroundColor;

  const MenuButton({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onPressed,
    this.backgroundColor = const Color(0xFFC3C3C3)
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      color: backgroundColor,
      child: InkWell(
        onTap: onPressed,
        child: Padding(
          padding: EdgeInsets.all(15),
          child: Row(
            children: [
              Icon(icon, size: 30, color: abuColor),
              SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    if (subtitle.isNotEmpty)
                      Text(
                        subtitle,
                        style: TextStyle(fontSize: 12, color: abuColor),
                      ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: abuColor),
            ],
          ),
        ),
      ),
    );
  }
}
