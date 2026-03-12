import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() => runApp(const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EdcDashboard(),
    ));

class EdcDashboard extends StatelessWidget {
  const EdcDashboard({super.key});

  static const Color edcBlue = Color(0xFF2E3192);
  static const Color lightGrey = Color(0xFFF7F8FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: edcBlue),
        actions: [
          const Icon(Icons.notifications_none, color: edcBlue),
          const SizedBox(width: 12),
          const Icon(Icons.headset_mic_outlined, color: edcBlue),
          const SizedBox(width: 12),
          const CircleAvatar(
            radius: 16,
            backgroundColor: Color(0xFFEEEEEE),
            child: Icon(Icons.person, color: Colors.grey, size: 20),
          ),
          const SizedBox(width: 16),
        ],
        title: Text('EDC APP', 
          style: GoogleFonts.kantumruyPro(color: edcBlue, fontWeight: FontWeight.bold, fontSize: 16)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            // TOP SECTION
            Row(
              children: [
                Expanded(child: _buildActionCard("បង់ប្រាក់តាមគណនី", "បង់ប្រាក់គ្រប់គណនីទាំងអស់", Icons.account_balance_wallet_outlined, Colors.green)),
                const SizedBox(width: 12),
                Expanded(child: _buildActionCard("គណនីបានភ្ជាប់", "1 គណនី", Icons.group_outlined, Colors.indigo, hasThreeDots: true)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _buildActionCard("បង់ប្រាក់រហ័ស", "ជ្រើសរើស/បង្កើត គំរូសងប្រាក់", Icons.monetization_on_outlined, Colors.orangeAccent)),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF1FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(child: Text("ភ្ជាប់គណនីថ្មី", style: GoogleFonts.kantumruyPro(color: edcBlue, fontWeight: FontWeight.bold, fontSize: 13))),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _buildAutoPayCard(),

            const SizedBox(height: 25),
            
            // CUSTOMER INFO
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Customer Name (KHR)", style: GoogleFonts.kantumruyPro(fontSize: 18, fontWeight: FontWeight.bold)),
                const Icon(Icons.more_horiz, color: Colors.grey),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.circle, color: Colors.green, size: 10),
                const SizedBox(width: 6),
                Text("កំពុងប្រើប្រាស់", style: GoogleFonts.kantumruyPro(color: Colors.green, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildStatusChip(Icons.description_outlined, "វិក្កយបត្រឌីជីថល", Colors.indigo, true),
                const SizedBox(width: 10),
                _buildStatusChip(FontAwesomeIcons.telegram, "Telegram", Colors.blue, false),
              ],
            ),
            const SizedBox(height: 15),
            
            // ID & METER INFO
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(color: lightGrey, borderRadius: BorderRadius.circular(8)),
              child: Row(
                children: [
                  _buildWhiteBadge("ID", "212041"),
                  const Padding(padding: EdgeInsets.symmetric(horizontal: 10), child: CircleAvatar(radius: 1.5, backgroundColor: Colors.grey)),
                  _buildWhiteBadge("ទីតាំងភ្ជាប់ចរន្ត", "P2797-1 006 RD"),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "ផ្ទះB3 ផ្លូវរំលំ ភូមិបំបែកខាងត្បូង សង្កាត់កាកាបទី១ ខណ្ឌពោធិ៍សែនជ័យ រាជធានីភ្នំពេញ",
              style: GoogleFonts.kantumruyPro(color: Colors.grey[600], fontSize: 12, height: 1.4),
            ),

            const SizedBox(height: 20),

            // BLUE CARD
            _buildMainBillCard(),

            const SizedBox(height: 25),

            // HISTORY SECTION
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.list_alt_rounded, color: edcBlue, size: 22),
                    const SizedBox(width: 8),
                    Text("វិក្កយបត្រ ខែចុងក្រោយ", style: GoogleFonts.kantumruyPro(fontWeight: FontWeight.bold, fontSize: 14)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(color: Color(0xFFF0F0F0), borderRadius: BorderRadius.circular(8)),
                  child: Row(
                    children: [
                      _buildToggleButton("1 ខែ", true),
                      _buildToggleButton("6 ខែ", false),
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("វិក្កយបត្រអគ្គិសនី 08/01/2026 - 06/02/2026", style: GoogleFonts.kantumruyPro(fontSize: 12)),
                Text("ទូទាត់រួច", style: GoogleFonts.kantumruyPro(color: Colors.green, fontSize: 12)),
              ],
            ),
            const Divider(height: 24),
            _row("ថ្ងៃធ្វើវិក្កយបត្រ", "11/02/2026"),
            _row("ថ្ងៃផុតកំណត់បង់ប្រាក់", "25/02/2026"),
            _row("ថាមពលប្រើប្រាស់", "136 kWh"),
            _row("តម្លៃសរុប", "82,960 ៛", isBold: true),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- Widgets ---

  Widget _buildActionCard(String title, String sub, IconData icon, Color color, {bool hasThreeDots = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      height: 80,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: color, size: 22),
              if (hasThreeDots) Icon(Icons.more_horiz, size: 16, color: Colors.grey[400]),
            ],
          ),
          const Spacer(),
          Text(title, style: GoogleFonts.kantumruyPro(fontSize: 12, fontWeight: FontWeight.bold)),
          Text(sub, style: GoogleFonts.kantumruyPro(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildAutoPayCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Color(0xFFEEEEEE)),
      ),
      child: Row(
        children: [
          Icon(Icons.receipt_long_outlined, color: Colors.purple[300], size: 26),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("ទូទាត់វិក្កយបត្រស្វ័យប្រវត្តិ", style: GoogleFonts.kantumruyPro(fontWeight: FontWeight.bold, fontSize: 13)),
                Text("វិក្កយបត្រនឹងត្រូវបានទូទាត់ដោយស្វ័យប្រវត្តិរៀងរាល់ខែ", style: GoogleFonts.kantumruyPro(fontSize: 10, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(IconData icon, String label, Color color, bool checked) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), border: Border.all(color: Color(0xFFE0E0E0))),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(label, style: GoogleFonts.kantumruyPro(fontSize: 11, fontWeight: FontWeight.w500)),
          const SizedBox(width: 4),
          Icon(checked ? Icons.check_circle : Icons.circle_outlined, color: checked ? Colors.green : Colors.grey[300], size: 16),
        ],
      ),
    );
  }

  Widget _buildWhiteBadge(String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(4), border: Border.all(color: Color(0xFFE0E0E0))),
          child: Text(label, style: const TextStyle(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 8),
        Text(value, style: GoogleFonts.kantumruyPro(fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    );
  }

  Widget _buildMainBillCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: edcBlue, borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerRight,
            child: Text("គិតត្រឹមថ្ងៃ 07/03/2026", style: GoogleFonts.kantumruyPro(color: Colors.white70, fontSize: 11)),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.receipt_rounded, color: Colors.white, size: 40),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: edcBlue,
                  elevation: 0,
                  minimumSize: const Size(80, 36),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                ),
                child: Text("បង់ប្រាក់", style: GoogleFonts.kantumruyPro(fontWeight: FontWeight.bold)),
              )
            ],
          ),
          const SizedBox(height: 12),
          Text("10 ៛", style: GoogleFonts.kantumruyPro(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          Text("សមតុល្យចុងក្រោយ", style: GoogleFonts.kantumruyPro(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildToggleButton(String text, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(color: active ? edcBlue : Colors.transparent, borderRadius: BorderRadius.circular(6)),
      child: Text(text, style: GoogleFonts.kantumruyPro(color: active ? Colors.white : Colors.grey, fontSize: 12, fontWeight: FontWeight.bold)),
    );
  }

  Widget _row(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: GoogleFonts.kantumruyPro(color: Colors.grey[600], fontSize: 13)),
          Text(value, style: GoogleFonts.kantumruyPro(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: isBold ? 15 : 13)),
        ],
      ),
    );
  }
}