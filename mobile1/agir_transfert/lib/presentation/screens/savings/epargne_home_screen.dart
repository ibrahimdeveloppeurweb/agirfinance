import 'package:flutter/material.dart';
import '../../../config/routes.dart';
import '../../../core/theme/app_colors.dart';

class EpargneHomeScreen extends StatelessWidget {
  const EpargneHomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Slate 50
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                // Premium Sliver App Bar
                SliverAppBar(
                  expandedHeight: 320.0,
                  floating: false,
                  pinned: true,
                  backgroundColor: Colors.white,
                  elevation: 0,
                  iconTheme: const IconThemeData(color: Colors.black87),
                  actions: [
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.support_agent_rounded, color: AppColors.primary, size: 18),
                      label: const Text(
                        "Besoin d'aide ?",
                        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: Stack(
                      fit: StackFit.expand,
                      children: [
                        // Background pattern or color
                        Container(
                          color: Colors.white,
                        ),
                        // Safe Graphic Area
                        Positioned(
                          top: 90,
                          left: 24,
                          right: 24,
                          bottom: 24,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFE0F2F1), Color(0xFFB2DFDB)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(32),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.teal.withOpacity(0.2),
                                  blurRadius: 24,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                // Abstract circles
                                Positioned(
                                  right: -20,
                                  top: -20,
                                  child: CircleAvatar(
                                    radius: 60,
                                    backgroundColor: Colors.white.withOpacity(0.2),
                                  ),
                                ),
                                Positioned(
                                  left: -30,
                                  bottom: -10,
                                  child: CircleAvatar(
                                    radius: 40,
                                    backgroundColor: Colors.white.withOpacity(0.3),
                                  ),
                                ),
                                // Main Icon
                                Container(
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.9),
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.05),
                                        blurRadius: 10,
                                      )
                                    ],
                                  ),
                                  child: const Icon(
                                    Icons.lock_rounded,
                                    size: 60,
                                    color: Color(0xFF00695C),
                                  ),
                                ),
                                // Floating small icons
                                const Positioned(
                                  top: 30,
                                  left: 50,
                                  child: Icon(Icons.star_rounded, color: Colors.orangeAccent, size: 24),
                                ),
                                const Positioned(
                                  bottom: 40,
                                  right: 40,
                                  child: Icon(Icons.monetization_on_rounded, color: Colors.amber, size: 32),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Content
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        const Text(
                          'Épargnez avec\nAGIR Finance !',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF0F172A),
                            height: 1.2,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Découvrez une façon simple et sécurisée de faire fructifier votre argent au quotidien.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey.shade600,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 40),
                        
                        // Benefits
                        _buildBenefitCard(
                          icon: Icons.trending_up_rounded,
                          bgColor: const Color(0xFFEEF2FF),
                          iconColor: const Color(0xFF4F46E5),
                          title: 'Générez jusqu\'à 6% d\'intérêts',
                          subtitle: 'Avec nos comptes épargne haute performance.',
                        ),
                        const SizedBox(height: 16),
                        _buildBenefitCard(
                          icon: Icons.money_off_rounded,
                          bgColor: const Color(0xFFFFF7ED),
                          iconColor: const Color(0xFFEA580C),
                          title: '0 frais de gestion',
                          subtitle: 'Gardez 100% de ce que vous gagnez.',
                        ),
                        const SizedBox(height: 16),
                        _buildBenefitCard(
                          icon: Icons.account_balance_rounded,
                          bgColor: const Color(0xFFFAF5FF),
                          iconColor: const Color(0xFF9333EA),
                          title: 'Sans plafond',
                          subtitle: 'Épargnez sans aucune limite de montant.',
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Bottom Button
          Container(
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 20,
                  offset: const Offset(0, -10),
                ),
              ],
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, AppRoutes.epargneNouveauCompte);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    'Épargner jusqu\'à 6%',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitCard({
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor, size: 28),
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
                    color: Color(0xFF0F172A),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade600,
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
