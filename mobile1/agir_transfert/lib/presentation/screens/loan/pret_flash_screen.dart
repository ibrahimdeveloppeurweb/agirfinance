import 'package:flutter/material.dart';
import '../../widgets/premium_background.dart';
import '../../../config/routes.dart';

class PretFlashScreen extends StatelessWidget {
  const PretFlashScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Prêt flash",
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w500),
        ),
        centerTitle: false,
      ),
      extendBodyBehindAppBar: true,
      body: PremiumBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),
                
                // Canal+
                _buildFactureItem(
                  iconWidget: Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: Colors.black87,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'CANAL+',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  title: 'Canal+',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.canalPlus, arguments: {'isLoan': true});
                  },
                ),
                

                
                // Prépayé CIE
                _buildFactureItem(
                  iconWidget: _buildCieSodeciLogo('CIE'),
                  title: 'Prépayé CIE',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.prepayeCie, arguments: {'isLoan': true});
                  },
                ),
                

                
                // Factures SODECI
                _buildFactureItem(
                  iconWidget: _buildCieSodeciLogo('SODECI', isSodeci: true),
                  title: 'Factures SODECI',
                  onTap: () {},
                ),

                // Voyage
                _buildFactureItem(
                  iconWidget: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.teal[50],
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Icon(Icons.directions_bus_rounded, color: Colors.teal[700]),
                    ),
                  ),
                  title: 'Voyage',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.voyageHome);
                  },
                  showDivider: false,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLogoPlaceholder(String text, Color bgColor) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Center(
        child: Text(
          text,
          style: TextStyle(color: bgColor, fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  Widget _buildCieSodeciLogo(String text, {bool isSodeci = false}) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text.substring(0, isSodeci ? 3 : 1),
              style: TextStyle(color: isSodeci ? Colors.green[700] : Colors.orange[700], fontSize: 10, fontWeight: FontWeight.bold),
            ),
            Text(
              text.substring(isSodeci ? 3 : 1),
              style: TextStyle(color: isSodeci ? Colors.green[900] : Colors.green[700], fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFactureItem({
    required Widget iconWidget,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
    Color? titleColor,
    Color? subtitleColor,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          leading: iconWidget,
          title: Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: titleColor ?? Colors.black87,
            ),
          ),
          subtitle: subtitle != null
              ? Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: subtitleColor ?? Colors.grey[600],
                  ),
                )
              : null,
          trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
          onTap: onTap,
        ),
        if (showDivider)
          Divider(
            height: 1,
            thickness: 1,
            indent: 84,
            endIndent: 20,
            color: Colors.grey[300],
          ),
      ],
    );
  }
}
