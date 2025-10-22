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
        primarySwatch: Colors.green,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        colorScheme: ColorScheme.light(
          primary: ijoprimer,
          secondary: ijoprimer,
        ),
      ),
      home: LandingPage(),
      routes: {
        '/signin': (context) => SignInPage(),
        '/signup': (context) => SignUpPage(),
        '/home': (context) => MainNavigationPage(),
      },
    );
  }
}

// Warna konsisten
const ijoprimer = Color(0xFF056818);
const ijoSekunder = Color(0xFF0A8F2D);
const ijoMuda = Color(0xFF4CAF50);
const abuColor = Color.fromARGB(255, 145, 145, 145);
const abuMudaColor = Color.fromARGB(255, 191, 190, 190);
const abuBackground = Color.fromARGB(255, 250, 250, 250);

class CustomHeader extends StatelessWidget {
  final String title;
  final bool showBackButton;
  final VoidCallback? onBackPressed;
  final VoidCallback? onProfileTap;

  const CustomHeader({
    super.key,
    required this.title,
    this.showBackButton = true,
    this.onBackPressed,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.fromLTRB(0, 23, 0, 0),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [ijoprimer, ijoSekunder],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 6, offset: Offset(0, 3)),
        ],
      ),
      child: Row(
        children: [
          if (showBackButton)
            IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: onBackPressed ?? () => Navigator.of(context).pop(),
            ),
          SizedBox(width: 12),
          Image.asset('assets/images/LOGO.png', width: 30, height: 30),
          SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'PERPUSTAKAAN UNMUL',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  title,
                  style: TextStyle(fontSize: 13, color: Colors.white70),
                ),
              ],
            ),
          ),
          InkWell(
            onTap: onProfileTap,
            child: Container(
              padding: EdgeInsets.all(2),
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: ijoprimer, size: 22),
              ),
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
                image: DecorationImage(
                  image: AssetImage('assets/images/back.jpg'),
                ),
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
                        Image.asset(
                          'assets/images/LOGO.png',
                          width: 120,
                          height: 120,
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
                        Navigator.pushReplacementNamed(context, '/signin');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ijoprimer,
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
                            'Jl. Kuaro Kampus-Gn. Kelua. kotak Pos 1068 Samarinda 75123 Kalimantan Timur, Indonesia',
                            style: TextStyle(
                              fontSize: 12,
                              color: ijoprimer,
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
            padding: EdgeInsets.fromLTRB(12, 5, 12, 12),
            child: Icon(icon, color: ijoprimer, size: 40),
          ),
          SizedBox(height: 5),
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

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;
  bool _rememberMe = false;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _handleSignIn() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      await Future.delayed(Duration(seconds: 2));

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: abuBackground,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: Stack(
          children: [
            Positioned(
              top: -50,
              right: -50,
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: ijoprimer.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Positioned(
              bottom: -30,
              left: -30,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: ijoSekunder.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Logo
                        Container(
                          padding: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: ijoprimer.withValues(alpha: 0.3),
                                blurRadius: 20,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            'assets/images/LOGO.png',
                            width: 100,
                            height: 100,
                          ),
                        ),
                        SizedBox(height: 30),
                        Text(
                          'Selamat Datang',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: ijoprimer,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Masuk ke Perpustakaan UNMUL',
                          style: TextStyle(fontSize: 16, color: abuColor),
                        ),
                        SizedBox(height: 40),
                        // Email Field
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 10,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: TextFormField(
                            controller: _emailController,
                            decoration: InputDecoration(
                              labelText: 'Email',
                              hintText: 'nama@unmul.ac.id',
                              prefixIcon: Icon(
                                Icons.email_outlined,
                                color: ijoprimer,
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Email harus diisi';
                              }
                              if (!value.contains('@')) {
                                return 'Email tidak valid';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 20),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.05),
                                blurRadius: 10,
                                offset: Offset(0, 5),
                              ),
                            ],
                          ),
                          child: TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            decoration: InputDecoration(
                              labelText: 'Password',
                              hintText: 'Masukkan password',
                              prefixIcon: Icon(
                                Icons.lock_outline,
                                color: ijoprimer,
                              ),
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: abuColor,
                                ),
                                onPressed: () {
                                  setState(() {
                                    _obscurePassword = !_obscurePassword;
                                  });
                                },
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Password harus diisi';
                              }
                              if (value.length < 6) {
                                return 'Password minimal 6 karakter';
                              }
                              return null;
                            },
                          ),
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Checkbox(
                                  value: _rememberMe,
                                  onChanged: (value) {
                                    setState(() {
                                      _rememberMe = value!;
                                    });
                                  },
                                  activeColor: ijoprimer,
                                ),
                                Text(
                                  'Ingat Saya',
                                  style: TextStyle(color: abuColor),
                                ),
                              ],
                            ),
                            TextButton(
                              onPressed: () {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text('Fitur lupa password'),
                                    backgroundColor: ijoprimer,
                                  ),
                                );
                              },
                              child: Text(
                                'Lupa Password?',
                                style: TextStyle(color: ijoprimer),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 30),
                        // Sign in Button
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            onPressed: _isLoading ? null : _handleSignIn,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: ijoprimer,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 5,
                            ),
                            child: _isLoading
                                ? CircularProgressIndicator(color: Colors.white)
                                : Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(width: 10),
                                      Text(
                                        'MASUK',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                          ),
                        ),
                        SizedBox(height: 20),
                        // Sign In Link
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Belum punya akun? ',
                              style: TextStyle(color: abuColor),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacementNamed(
                                  context,
                                  '/signup',
                                );
                              },
                              child: Text(
                                'Daftar',
                                style: TextStyle(
                                  color: ijoprimer,
                                  fontWeight: FontWeight.bold,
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
      ),
    );
  }
}

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _namaController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignUp() async {
    if (_formKey.currentState!.validate()) {
      if (!_agreeToTerms) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Anda harus menyetujui syarat dan ketentuan'),
            backgroundColor: Colors.red,
          ),
        );
        return;
      }

      setState(() {
        _isLoading = true;
      });

      await Future.delayed(Duration(seconds: 2));

      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      Navigator.pushReplacementNamed(context, '/signin');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Pendaftaran Berhasil, silahkan masuk'),
          backgroundColor: ijoprimer,
        ),
      );
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool obscureText = false,
    Widget? suffixIcon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: ijoprimer),
          suffixIcon: suffixIcon,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white,
        ),
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: abuBackground,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: -30,
              left: -30,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  color: ijoprimer.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
            Column(
              children: [
                // Header
                Container(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.arrow_back, color: ijoprimer),
                        onPressed: () => Navigator.pop(context),
                      ),
                      SizedBox(width: 10),
                      Text(
                        'Daftar Akun',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: ijoprimer,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(10),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          // Logo kecil
                          Image.asset(
                            'assets/images/LOGO.png',
                            width: 80,
                            height: 80,
                          ),
                          SizedBox(height: 20),
                          Text(
                            'Buat Akun Baru',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: ijoprimer,
                            ),
                          ),
                          SizedBox(height: 30),
                          // Nama Field
                          _buildTextField(
                            controller: _namaController,
                            label: 'Nama Lengkap',
                            hint: 'Masukkan nama lengkap',
                            icon: Icons.person_outline,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Nama harus diisi';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
                          // Email Field
                          _buildTextField(
                            controller: _emailController,
                            label: 'Email',
                            hint: 'nama@unmul.ac.id',
                            icon: Icons.email_outlined,
                            keyboardType: TextInputType.emailAddress,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Email harus diisi';
                              }
                              if (!value.contains('@')) {
                                return 'Email tidak valid';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
                          // Password Field
                          _buildTextField(
                            controller: _passwordController,
                            label: 'Password',
                            hint: 'Minimal 6 karakter',
                            icon: Icons.lock_outline,
                            obscureText: _obscurePassword,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: abuColor,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscurePassword = !_obscurePassword;
                                });
                              },
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Password harus diisi';
                              }
                              if (value.length < 6) {
                                return 'Password minimal 6 karakter';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 15),
                          _buildTextField(
                            controller: _confirmPasswordController,
                            label: 'Konfirmasi Password',
                            hint: 'Ulangi password',
                            icon: Icons.lock_outline,
                            obscureText: _obscureConfirmPassword,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureConfirmPassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: abuColor,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureConfirmPassword =
                                      !_obscureConfirmPassword;
                                });
                              },
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Konfirmasi password harus diisi';
                              }
                              if (value != _passwordController.text) {
                                return 'Password tidak sama';
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 20),
                          Row(
                            children: [
                              Checkbox(
                                value: _agreeToTerms,
                                onChanged: (value) {
                                  setState(() {
                                    _agreeToTerms = value!;
                                  });
                                },
                                activeColor: ijoprimer,
                              ),
                              Expanded(
                                child: Text(
                                  'Saya menyetujui syarat dan ketentuan',
                                  style: TextStyle(color: abuColor),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 30),
                          SizedBox(
                            width: double.infinity,
                            height: 55,
                            child: ElevatedButton(
                              onPressed: _isLoading ? null : _handleSignUp,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ijoprimer,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 5,
                              ),
                              child: _isLoading
                                  ? CircularProgressIndicator(
                                      color: Colors.white,
                                    )
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.person_add,
                                          color: Colors.white,
                                        ),
                                        SizedBox(width: 10),
                                        Text(
                                          'DAFTAR',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                          ),
                          SizedBox(height: 20),
                          // Sign In Link
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Sudah punya akun? ',
                                style: TextStyle(color: abuColor),
                              ),
                              TextButton(
                                onPressed: () {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/signin',
                                  );
                                },
                                child: Text(
                                  'Masuk',
                                  style: TextStyle(
                                    color: ijoprimer,
                                    fontWeight: FontWeight.bold,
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
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final List<Widget> _pages = [
    HomePage(onMenuTap: (index) {}),
    KelolaBuku(),
    KelolaAnggota(),
    MenuPeminjaman(),
    KelolaTamu(),
  ];

  void _handleMenuTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    _pages[0] = HomePage(onMenuTap: _handleMenuTap);

    return Scaffold(
      key: _scaffoldKey,
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black12,
              blurRadius: 10,
              offset: Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          selectedItemColor: ijoprimer,
          unselectedItemColor: abuColor,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
            BottomNavigationBarItem(
              icon: Icon(Icons.my_library_books),
              label: 'Buku',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Anggota'),
            BottomNavigationBarItem(
              icon: Icon(Icons.swap_horiz),
              label: 'Peminjaman',
            ),
            BottomNavigationBarItem(icon: Icon(Icons.book), label: 'Tamu'),
          ],
        ),
      ),
      endDrawer: ProfileDrawer(),
    );
  }
}

class ProfileDrawer extends StatelessWidget {
  const ProfileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [ijoprimer, ijoSekunder],
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.transparent),
              child: Column(
                children: [
                  Container(
                    height: 60,
                    padding: EdgeInsets.all(4),
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.person, size: 50, color: ijoprimer),
                    ),
                  ),
                  SizedBox(height: 15),
                  Text(
                    'Nayla',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'nayla@unmul.com',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                leading: Icon(Icons.person, color: Colors.white),
                title: Text(
                  'Profil Saya',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                leading: Icon(Icons.help_outline, color: Colors.white),
                title: Text('Bantuan', style: TextStyle(color: Colors.white)),
              ),
            ),
            SizedBox(height: 20),
            Divider(
              color: Colors.white30,
              thickness: 1,
              indent: 20,
              endIndent: 20,
            ),
            SizedBox(height: 10),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ListTile(
                leading: Icon(Icons.logout, color: Colors.white),
                title: Text('Keluar', style: TextStyle(color: Colors.white)),
                onTap: () {
                  Navigator.pop(context);
                  _showLogoutDialog(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          icon: Icon(Icons.exit_to_app, color: ijoprimer, size: 48),
          title: Text('Keluar', style: TextStyle(color: ijoprimer)),
          content: Text('Apakah Anda yakin ingin keluar?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Batal', style: TextStyle(color: abuColor)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/signin',
                  (route) => false,
                );
              },
              child: Text('Ya', style: TextStyle(color: ijoprimer)),
            ),
          ],
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  final Function(int) onMenuTap;
  const HomePage({super.key, required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomHeader(
          title: 'Menu Utama',
          showBackButton: false,
          onProfileTap: () {
            Scaffold.of(context).openEndDrawer();
          },
        ),
        Expanded(
          child: Container(
            color: abuBackground,
            child: ListView(
              padding: EdgeInsets.all(20),
              children: [
                SizedBox(height: 10),
                // Welcome Card
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [ijoprimer, ijoSekunder],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: ijoprimer.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Selamat Datang!',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 5),
                            Text(
                              'Perpustakaan UNMUL',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.library_books, color: Colors.white, size: 50),
                    ],
                  ),
                ),
                SizedBox(height: 25),
                Text(
                  'Menu Utama',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ijoprimer,
                  ),
                ),
                SizedBox(height: 15),
                MenuButton(
                  icon: Icons.my_library_books,
                  title: 'Kelola Buku',
                  subtitle: 'Tambah dan lihat daftar buku',
                  onPressed: () {
                    onMenuTap(1);
                  },
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.people,
                  title: 'Kelola Anggota',
                  subtitle: 'Tambah dan lihat daftar anggota',
                  onPressed: () {
                    onMenuTap(2);
                  },
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.swap_horiz,
                  title: 'Peminjaman & Pengembalian',
                  subtitle: 'Pinjam dan kembalikan buku',
                  onPressed: () {
                    onMenuTap(3);
                  },
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.book,
                  title: 'Buku Tamu',
                  subtitle: 'Tambah dan lihat tamu perpustakaan',
                  onPressed: () {
                    onMenuTap(4);
                  },
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ],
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

  Future<void> _startExitTimer() async {
    await Future.delayed(Duration(seconds: 3));
    if (!mounted) return;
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
    return Column(
      children: [
        CustomHeader(
          title: 'Kelola Buku',
          showBackButton: false,
          onProfileTap: () {
            Scaffold.of(context).openEndDrawer();
          },
        ),
        Expanded(
          child: Container(
            color: abuBackground,
            child: ListView(
              padding: EdgeInsets.all(20),
              children: [
                SizedBox(height: 10),
                Text(
                  'Menu Buku',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ijoprimer,
                  ),
                ),
                SizedBox(height: 15),
                MenuButton(
                  icon: Icons.add_circle,
                  title: 'Tambah Buku',
                  subtitle: 'Tambah buku baru ke perpustakaan',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.list,
                  title: 'Lihat Semua Buku',
                  subtitle: 'Tampilkan daftar semua buku',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.search,
                  title: 'Cari Buku',
                  subtitle: 'Cari buku berdasarkan judul atau pengarang',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.category,
                  title: 'Kategori Buku',
                  subtitle: 'Kelola kategori dan genre buku',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class KelolaAnggota extends StatelessWidget {
  const KelolaAnggota({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomHeader(
          title: 'Kelola Anggota',
          showBackButton: false,
          onProfileTap: () {
            Scaffold.of(context).openEndDrawer();
          },
        ),
        Expanded(
          child: Container(
            color: abuBackground,
            child: ListView(
              padding: EdgeInsets.all(20),
              children: [
                SizedBox(height: 10),
                Text(
                  'Menu Anggota',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ijoprimer,
                  ),
                ),
                SizedBox(height: 15),
                MenuButton(
                  icon: Icons.person_add,
                  title: 'Tambah Anggota',
                  subtitle: 'Daftarkan anggota baru',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.people_outline,
                  title: 'Lihat Semua Anggota',
                  subtitle: 'Tampilkan daftar semua anggota',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.history,
                  title: 'Riwayat Anggota',
                  subtitle: 'Lihat riwayat peminjaman anggota',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class MenuPeminjaman extends StatelessWidget {
  const MenuPeminjaman({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomHeader(
          title: 'Peminjaman & Pengembalian',
          showBackButton: false,
          onProfileTap: () {
            Scaffold.of(context).openEndDrawer();
          },
        ),
        Expanded(
          child: Container(
            color: abuBackground,
            child: ListView(
              padding: EdgeInsets.all(20),
              children: [
                SizedBox(height: 10),
                Text(
                  'Menu Peminjaman',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ijoprimer,
                  ),
                ),
                SizedBox(height: 15),
                MenuButton(
                  icon: Icons.book_online,
                  title: 'Pinjam Buku',
                  subtitle: 'Proses peminjaman buku',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.assignment_return,
                  title: 'Kembalikan Buku',
                  subtitle: 'Proses pengembalian buku',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.schedule,
                  title: 'Peminjaman Aktif',
                  subtitle: 'Lihat daftar buku yang sedang dipinjam',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class KelolaTamu extends StatelessWidget {
  const KelolaTamu({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomHeader(
          title: 'Buku Tamu',
          showBackButton: false,
          onProfileTap: () {
            Scaffold.of(context).openEndDrawer();
          },
        ),
        Expanded(
          child: Container(
            color: abuBackground,
            child: ListView(
              padding: EdgeInsets.all(20),
              children: [
                SizedBox(height: 10),
                Text(
                  'Menu Tamu',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ijoprimer,
                  ),
                ),
                SizedBox(height: 15),
                MenuButton(
                  icon: Icons.person_add,
                  title: 'Tambah Tamu',
                  subtitle: 'Daftarkan tamu perpustakaan',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.people_outline,
                  title: 'Lihat Tamu',
                  subtitle: 'Tampilkan daftar semua tamu',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
                SizedBox(height: 12),
                MenuButton(
                  icon: Icons.analytics,
                  title: 'Statistik Kunjungan',
                  subtitle: 'Lihat statistik kunjungan tamu',
                  onPressed: () {},
                  backgroundColor: Colors.white,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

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
    this.backgroundColor = const Color(0xFFC3C3C3),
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
              Icon(icon, size: 35, color: ijoprimer),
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
