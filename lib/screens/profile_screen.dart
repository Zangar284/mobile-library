import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:mobile_library/services/localization_service.dart';
import 'package:mobile_library/widgets/glass_container.dart';
import '../services/auth_service.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final loc = Provider.of<LocalizationService>(context);
    final user = authService.user;

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.deepPurple.shade900, Colors.black],
          ),
        ),
        child: Column(
          children: [
            SizedBox(height: kToolbarHeight + 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    loc.translate('profile'),
                    style: GoogleFonts.poppins(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Center(
              child: CircleAvatar(
                radius: 60,
                backgroundColor: Colors.white10,
                child: Icon(Icons.person, size: 80, color: Colors.white70),
              ),
            ),
            SizedBox(height: 24),
            Text(
              user?.email ?? '---',
              style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            SizedBox(height: 40),
            Expanded(
              child: GlassContainer(
                margin: EdgeInsets.all(24),
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(loc.translate('language'), style: TextStyle(color: Colors.white70, fontSize: 16)),
                    SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _langTile(loc, 'English', 'en'),
                        _langTile(loc, 'Русский', 'ru'),
                        _langTile(loc, 'Қазақша', 'kk'),
                      ],
                    ),
                    Divider(color: Colors.white24, height: 40),
                    ListTile(
                      leading: Icon(Icons.logout, color: Colors.redAccent),
                      title: Text(loc.translate('logout'), style: TextStyle(color: Colors.redAccent)),
                      onTap: () async {
                        await authService.logout();
                        Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _langTile(LocalizationService loc, String label, String code) {
    bool active = loc.currentLanguage == code;
    return GestureDetector(
      onTap: () => loc.setLanguage(code),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: active ? Colors.white24 : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white10),
        ),
        child: Text(label, style: TextStyle(color: Colors.white, fontWeight: active ? FontWeight.bold : FontWeight.normal)),
      ),
    );
  }
}
