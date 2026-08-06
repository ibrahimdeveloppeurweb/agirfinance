import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'widgets/rib_bottom_sheet.dart';

class BanqueScreen extends StatelessWidget {
  const BanqueScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9), // Deeper cool grey to make white cards pop
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        title: const Text(
          'Ma Banque',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w800,
            fontSize: 22,
            letterSpacing: -0.5,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Premium Bank Card
                _buildPremiumCard(),
                const SizedBox(height: 40),
                
                // Services Title
                const Text(
                  'Services Bancaires',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1E293B),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 20),
                
                // Grouped Action List (iOS Settings Style)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.03),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      _buildPremiumActionTile(
                        icon: Icons.receipt_long_rounded,
                        title: 'Consulter mon RIB',
                        subtitle: 'Détails de votre compte',
                        bgColor: const Color(0xFFE0F2F1),
                        iconColor: Colors.teal[700]!,
                        isFirst: true,
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) => const RibBottomSheet(),
                          );
                        },
                      ),
                      _buildDivider(),
                      _buildPremiumActionTile(
                        icon: Icons.monetization_on_rounded,
                        title: 'Demander un prêt',
                        subtitle: 'Crédit rapide et simple',
                        bgColor: const Color(0xFFE8F5E9),
                        iconColor: Colors.green[700]!,
                        onTap: () {
                          Navigator.pushNamed(context, '/loan_welcome');
                        },
                      ),
                      _buildDivider(),
                      _buildPremiumActionTile(
                        icon: Icons.diversity_3_rounded,
                        title: 'Tontine',
                        subtitle: 'Épargne collaborative',
                        bgColor: const Color(0xFFFFF8E1),
                        iconColor: Colors.amber[700]!,
                        onTap: () {
                          Navigator.pushNamed(context, '/tontine_home');
                        },
                      ),
                      _buildDivider(),
                      _buildPremiumActionTile(
                        icon: Icons.savings_rounded,
                        title: 'Épargner',
                        subtitle: 'Faire fructifier votre argent',
                        bgColor: const Color(0xFFF3E5F5),
                        iconColor: Colors.purple[700]!,
                        onTap: () {
                          Navigator.pushNamed(context, '/epargne_home');
                        },
                      ),
                      _buildDivider(),
                      _buildPremiumActionTile(
                        icon: Icons.list_alt_rounded,
                        title: 'Mes prêts',
                        subtitle: 'Suivi de vos crédits',
                        bgColor: const Color(0xFFE3F2FD),
                        iconColor: Colors.blue[700]!,
                        onTap: () {
                          Navigator.pushNamed(context, '/mes_prets');
                        },
                      ),
                      _buildDivider(),
                      _buildPremiumActionTile(
                        icon: Icons.location_on_rounded,
                        title: 'Trouver une agence',
                        subtitle: 'Localiser nos points de vente',
                        bgColor: const Color(0xFFEFEBE9),
                        iconColor: Colors.brown[700]!,
                        isLast: true,
                        onTap: () {
                          Navigator.pushNamed(context, '/agences');
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPremiumCard() {
    return Container(
      width: double.infinity,
      height: 220,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primary,
            AppColors.primary.withOpacity(0.8),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.4),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
          // Decorative background circles
          Positioned(
            right: -40,
            top: -40,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
              ),
            ),
          ),
          Positioned(
            left: -20,
            bottom: -60,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),
          // Content
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Compte Principal',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'SGCI',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'CI008 01234 000567890123 45',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      letterSpacing: 2.0,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Courier', // Gives a nice credit card number feel
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Société Générale Côte d\'Ivoire',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Icon(Icons.contactless_rounded, color: Colors.white.withOpacity(0.8), size: 28),
                    ],
                  ),
                ],
              ),
            ],
          ),
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.only(left: 72.0, right: 16.0),
      child: Divider(height: 1, color: Colors.grey.shade100, thickness: 1.5),
    );
  }

  Widget _buildPremiumActionTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color bgColor,
    required Color iconColor,
    required VoidCallback onTap,
    bool isFirst = false,
    bool isLast = false,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.vertical(
          top: isFirst ? const Radius.circular(24) : Radius.zero,
          bottom: isLast ? const Radius.circular(24) : Radius.zero,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, color: iconColor, size: 26),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.shade300, size: 16),
            ],
          ),
        ),
      ),
    );
  }
}
