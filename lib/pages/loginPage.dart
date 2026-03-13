import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
LoginPage({super.key});

TextEditingController emailController = TextEditingController();
TextEditingController passwordController = TextEditingController();

  @overridefl
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            width: 393,
            height: 852,
            clipBehavior: Clip.antiAlias,
            decoration: const BoxDecoration(color: Colors.white),
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  top: 130,
                  child: Container(
                    width: 393,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // IMAGE LOGIN
                        Container(
                          width: 208,
                          height: 258,
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/lokaLogin.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // --- Bagian Input Email ---
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Email',
                            style: TextStyle(
                              color: Color(0xFF858597),
                              fontSize: 15,
                              fontFamily: 'Plus Jakarta Sans',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const TextField(
                          style: TextStyle(color: Colors.black), // Warna teks saat mengetik
                          decoration: InputDecoration(
                            hintText: 'dummy@gmail.com',
                            hintStyle: TextStyle(color: Color(0xFFC4C4C4)),
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xFFE9E7E8)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        // --- Bagian Input Sandi ---
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Sandi',
                            style: TextStyle(
                              color: Color(0xFF858597),
                              fontSize: 15,
                              fontFamily: 'Plus Jakarta Sans',
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        const TextField(
                          obscureText: true, // Biar teks sandi jadi bintang-bintang/titik
                          style: TextStyle(color: Colors.black),
                          decoration: InputDecoration(
                            enabledBorder: UnderlineInputBorder(
                              borderSide: BorderSide(color: Color(0xFFE9E7E8)),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        // TOMBOL MASUK
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: ShapeDecoration(
                            color: const Color(0xFF059669),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            shadows: const [BoxShadow(color: Color(0xFF69C2A6), offset: Offset(0, 4))],
                          ),
                          child: const Text(
                            'MASUK',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700),
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text('Atau', style: TextStyle(color: Color(0xFF919191))),
                        const SizedBox(height: 20),
                        // TOMBOL GOOGLE
                        Container(
                          width: 212,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: ShapeDecoration(
                            color: const Color(0xFFFFFDFE),
                            shape: RoundedRectangleBorder(
                              side: const BorderSide(width: 2, color: Color(0xFFE9E7E8)),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Google',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFFE2725B), fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // HEADER (Back Button & Title)
                Positioned(
                  left: 0,
                  top: 49,
                  child: SizedBox(
                    width: 393,
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                          onPressed: () => Navigator.pop(context),
                        ),
                        const Expanded(
                          child: Text(
                            'Masukkan detail akun',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFF858597), fontWeight: FontWeight.w700),
                          ),
                        ),
                        const SizedBox(width: 40), // Spacer seimbang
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