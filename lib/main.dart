import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator Volume',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

// ─────────────────────────────────────────────
// HOME PAGE
// ─────────────────────────────────────────────
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> shapes = [
      {
        'name': 'Kubus',
        'subtitle': 'V = s³',
        'icon': Icons.crop_square_rounded,
        'color': const Color(0xFF1565C0),
        'gradient': [const Color(0xFF1565C0), const Color(0xFF42A5F5)],
        'page': const KubusPage(),
      },
      {
        'name': 'Tabung',
        'subtitle': 'V = π × r² × t',
        'icon': Icons.data_saver_off_rounded,
        'color': const Color(0xFF2E7D32),
        'gradient': [const Color(0xFF2E7D32), const Color(0xFF66BB6A)],
        'page': const TabungPage(),
      },
      {
        'name': 'Bola',
        'subtitle': 'V = 4/3 × π × r³',
        'icon': Icons.circle_outlined,
        'color': const Color(0xFF6A1B9A),
        'gradient': [const Color(0xFF6A1B9A), const Color(0xFFBA68C8)],
        'page': const BolaPage(),
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Kalkulator Volume',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Header Banner
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF1565C0),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
            child: const Column(
              children: [
                Icon(Icons.calculate_rounded, size: 56, color: Colors.white70),
                SizedBox(height: 8),
                Text(
                  'Pilih Bangun Ruang',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Hitung volume dengan mudah dan cepat',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Cards
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: shapes.length,
              itemBuilder: (context, index) {
                final shape = shapes[index];
                return _ShapeCard(
                  name: shape['name'],
                  subtitle: shape['subtitle'],
                  icon: shape['icon'],
                  gradient: shape['gradient'],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => shape['page']),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ShapeCard extends StatelessWidget {
  final String name;
  final String subtitle;
  final IconData icon;
  final List<Color> gradient;
  final VoidCallback onTap;

  const _ShapeCard({
    required this.name,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: gradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: gradient[0].withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: Colors.white, size: 36),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.85),
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Colors.white70,
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// BASE CALCULATOR PAGE
// ─────────────────────────────────────────────
abstract class _BaseCalculatorPage extends StatefulWidget {
  const _BaseCalculatorPage({super.key});
}

abstract class _BaseCalculatorState<T extends _BaseCalculatorPage>
    extends State<T> {
  String? hasil;
  bool hasError = false;

  String get title;
  String get rumus;
  Color get themeColor;
  List<Color> get gradientColors;
  IconData get shapeIcon;

  Widget buildInputSection();

  double? hitungVolume();

  void hitung() {
    setState(() {
      final vol = hitungVolume();
      if (vol == null) {
        hasil = null;
        hasError = true;
      } else {
        hasil =
        vol % 1 == 0 ? vol.toStringAsFixed(0) : vol.toStringAsFixed(4);
        hasError = false;
      }
    });
  }

  void reset();

  Widget _buildResultCard() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: hasError ? const Color(0xFFFFEBEE) : const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: hasError ? Colors.red.shade200 : Colors.green.shade200,
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Icon(
            hasError ? Icons.error_outline_rounded : Icons.check_circle_outline_rounded,
            color: hasError ? Colors.red : Colors.green,
            size: 36,
          ),
          const SizedBox(height: 8),
          Text(
            hasError ? 'Input tidak valid!' : 'Volume Bangun Ruang',
            style: TextStyle(
              color: hasError ? Colors.red : Colors.green.shade700,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
          if (!hasError && hasil != null) ...[
            const SizedBox(height: 8),
            Text(
              '$hasil satuan³',
              style: TextStyle(
                color: themeColor,
                fontWeight: FontWeight.bold,
                fontSize: 28,
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: themeColor,
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'Volume $title',
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
              child: Column(
                children: [
                  Icon(shapeIcon, size: 64, color: Colors.white.withOpacity(0.9)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      rumus,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Input Card
            Padding(
              padding: const EdgeInsets.all(20),
              child: Card(
                elevation: 4,
                shadowColor: themeColor.withOpacity(0.2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Masukkan Ukuran',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: themeColor,
                        ),
                      ),
                      const SizedBox(height: 16),
                      buildInputSection(),
                      const SizedBox(height: 24),

                      // Tombol Hitung & Reset
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: hitung,
                              icon: const Icon(Icons.calculate_rounded),
                              label: const Text(
                                'Hitung',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: themeColor,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 3,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                reset();
                                hasil = null;
                                hasError = false;
                              });
                            },
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Reset'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey.shade200,
                              foregroundColor: Colors.grey.shade700,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 14, horizontal: 20),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                          ),
                        ],
                      ),

                      // Hasil
                      if (hasil != null || hasError) ...[
                        const SizedBox(height: 20),
                        _buildResultCard(),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, color: themeColor),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: themeColor, width: 2),
        ),
        filled: true,
        fillColor: Colors.grey.shade50,
        labelStyle: TextStyle(color: themeColor),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// KUBUS PAGE
// ─────────────────────────────────────────────
class KubusPage extends _BaseCalculatorPage {
  const KubusPage({super.key});

  @override
  State<KubusPage> createState() => _KubusPageState();
}

class _KubusPageState extends _BaseCalculatorState<KubusPage> {
  final TextEditingController _sisiController = TextEditingController();

  @override
  String get title => 'Kubus';
  @override
  String get rumus => 'V = s³';
  @override
  Color get themeColor => const Color(0xFF1565C0);
  @override
  List<Color> get gradientColors =>
      [const Color(0xFF1565C0), const Color(0xFF42A5F5)];
  @override
  IconData get shapeIcon => Icons.crop_square_rounded;

  @override
  Widget buildInputSection() {
    return buildTextField(
      controller: _sisiController,
      label: 'Panjang Sisi (s)',
      hint: 'Contoh: 5',
      icon: Icons.straighten_rounded,
    );
  }

  @override
  double? hitungVolume() {
    final s = double.tryParse(_sisiController.text.trim());
    if (s == null || s <= 0) return null;
    return pow(s, 3).toDouble();
  }

  @override
  void reset() => _sisiController.clear();

  @override
  void dispose() {
    _sisiController.dispose();
    super.dispose();
  }
}

// ─────────────────────────────────────────────
// TABUNG PAGE
// ─────────────────────────────────────────────
class TabungPage extends _BaseCalculatorPage {
  const TabungPage({super.key});

  @override
  State<TabungPage> createState() => _TabungPageState();
}

class _TabungPageState extends _BaseCalculatorState<TabungPage> {
  final TextEditingController _jariController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();

  @override
  String get title => 'Tabung';
  @override
  String get rumus => 'V = π × r² × t';
  @override
  Color get themeColor => const Color(0xFF2E7D32);
  @override
  List<Color> get gradientColors =>
      [const Color(0xFF2E7D32), const Color(0xFF66BB6A)];
  @override
  IconData get shapeIcon => Icons.data_saver_off_rounded;

  @override
  Widget buildInputSection() {
    return Column(
      children: [
        buildTextField(
          controller: _jariController,
          label: 'Jari-jari (r)',
          hint: 'Contoh: 7',
          icon: Icons.radio_button_unchecked_rounded,
        ),
        const SizedBox(height: 16),
        buildTextField(
          controller: _tinggiController,
          label: 'Tinggi (t)',
          hint: 'Contoh: 10',
          icon: Icons.height_rounded,
        ),
      ],
    );
  }

  @override
  double? hitungVolume() {
    final r = double.tryParse(_jariController.text.trim());
    final t = double.tryParse(_tinggiController.text.trim());
    if (r == null || t == null || r <= 0 || t <= 0) return null;
    return pi * pow(r, 2) * t;
  }

  @override
  void reset() {
    _jariController.clear();
    _tinggiController.clear();
  }

  @override
  void dispose() {
    _jariController.dispose();
    _tinggiController.dispose();
    super.dispose();
  }
}

// ─────────────────────────────────────────────
// BOLA PAGE
// ─────────────────────────────────────────────
class BolaPage extends _BaseCalculatorPage {
  const BolaPage({super.key});

  @override
  State<BolaPage> createState() => _BolaPageState();
}

class _BolaPageState extends _BaseCalculatorState<BolaPage> {
  final TextEditingController _jariController = TextEditingController();

  @override
  String get title => 'Bola';
  @override
  String get rumus => 'V = 4/3 × π × r³';
  @override
  Color get themeColor => const Color(0xFF6A1B9A);
  @override
  List<Color> get gradientColors =>
      [const Color(0xFF6A1B9A), const Color(0xFFBA68C8)];
  @override
  IconData get shapeIcon => Icons.circle_outlined;

  @override
  Widget buildInputSection() {
    return buildTextField(
      controller: _jariController,
      label: 'Jari-jari (r)',
      hint: 'Contoh: 6',
      icon: Icons.radio_button_unchecked_rounded,
    );
  }

  @override
  double? hitungVolume() {
    final r = double.tryParse(_jariController.text.trim());
    if (r == null || r <= 0) return null;
    return (4 / 3) * pi * pow(r, 3);
  }

  @override
  void reset() => _jariController.clear();

  @override
  void dispose() {
    _jariController.dispose();
    super.dispose();
  }
}