import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:resepku/pages/home_page.dart';
import 'package:resepku/pages/login_page.dart';
import 'package:resepku/providers/favorite_provider.dart';
import 'package:resepku/services/auth_service.dart';

/// Menentukan halaman pertama berdasarkan status login.
/// Tidak ada Navigator.push: saat status berubah, StreamBuilder
/// melakukan build ulang dan menampilkan halaman yang sesuai.
class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  // Stream dibuat SEKALI di initState, sama seperti Future pada P11
  late final Stream<String?> _authStream;

  @override
  void initState() {
    super.initState();
    final favorites = context.read<FavoriteProvider>();
    // Latihan 3: setiap kali akun berganti, favorit dimuat ulang untuk
    // akun tersebut sebelum HomePage tampil
    _authStream =
        context.read<AuthService>().authStateChanges().asyncMap((email) async {
      if (email == null) {
        favorites.reset();
      } else {
        await favorites.load();
      }
      return email;
    });
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<String?>(
      stream: _authStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final email = snapshot.data;
        return email == null ? const LoginPage() : const HomePage();
      },
    );
  }
}
