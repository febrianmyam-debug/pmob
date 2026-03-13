import 'package:flutter/material.dart';
import 'package:loka/pages/loginPage.dart';

class WelcomePage extends StatelessWidget {
  WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          SizedBox(
            width: 393,
            height: 852,
            child: Stack(
              children: [
                Positioned(
                  left: 2,
                  top: 125,
                  child: Container(
                    width: 392,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // IMAGE PLACEHOLDER
                        Container(
                          width: 304,
                          height: 265,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/lokaWelcome.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Apakah kamu sudah punya akun Loka?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF919191),
                            fontSize: 15,
                            fontFamily: 'Plus Jakarta Sans',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: 'Selamat Datang!',
                                style: TextStyle(
                                  color: Color(0xFF1F1F39),
                                  fontSize: 32,
                                  fontFamily: 'Plus Jakarta Sans',
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        // BUTTON MASUK
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => LoginPage()),
                            );
                          },
                          child: Container(
                            width: 312,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            decoration: ShapeDecoration(
                              color: const Color(0xFF059669),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              shadows: const [
                                BoxShadow(
                                  color: Color(0xFF69C2A6),
                                  offset: Offset(0, 4),
                                )
                              ],
                            ),
                            child: const Text(
                              'MASUK',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontFamily: 'Plus Jakarta Sans',
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Baru bergabung dengan LokaGo?',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF919191),
                            fontSize: 15,
                            fontFamily: 'Plus Jakarta Sans',
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 12),
                        // BUTTON DAFTAR
                        InkWell(
                          onTap: () {
                            // Tambahkan navigasi ke halaman daftar di sini
                          },
                          child: Container(
                            width: 312,
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                            decoration: ShapeDecoration(
                              color: const Color(0xFFFFFDFE),
                              shape: RoundedRectangleBorder(
                                side: const BorderSide(width: 2, color: Color(0xFFE9E7E8)),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              shadows: const [
                                BoxShadow(
                                  color: Color(0xFFE7E4E7),
                                  offset: Offset(0, 2),
                                )
                              ],
                            ),
                            child: const Text(
                              'DAFTAR SEKARANG',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Color(0xFFE2725B),
                                fontSize: 15,
                                fontFamily: 'Plus Jakarta Sans',
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}