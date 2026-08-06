import 'package:flutter/material.dart';
import '../../../config/routes.dart';
import '../../../core/theme/app_colors.dart';

class EpargneNouveauCompteScreen extends StatefulWidget {
  const EpargneNouveauCompteScreen({Key? key}) : super(key: key);

  @override
  State<EpargneNouveauCompteScreen> createState() => _EpargneNouveauCompteScreenState();
}

class _EpargneNouveauCompteScreenState extends State<EpargneNouveauCompteScreen> {
  final TextEditingController _nameController = TextEditingController();
  IconData _selectedIcon = Icons.savings_rounded;
  Color _iconColor = AppColors.primary;
  Color _iconBgColor = AppColors.primary.withOpacity(0.1);
  
  final List<String> _suggestions = [
    'Imprévus', 'Tirelire', 'Études', 'Vacances',
    'Donations', 'Cadeau', 'Travail', 'Famille', 'Tontine'
  ];

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_onNameChanged);
  }

  void _onNameChanged() {
    String name = _nameController.text.toLowerCase();
    IconData icon = Icons.savings_rounded; // default
    Color color = AppColors.primary;
    Color bgColor = AppColors.primary.withOpacity(0.1);

    if (name.contains('imprévus') || name.contains('urgence')) {
      icon = Icons.emergency_rounded;
      color = const Color(0xFFDC2626);
      bgColor = const Color(0xFFFEE2E2);
    } else if (name.contains('tirelire')) {
      icon = Icons.savings_rounded;
      color = Colors.pink;
      bgColor = Colors.pink.shade50;
    } else if (name.contains('étude') || name.contains('ecole')) {
      icon = Icons.school_rounded;
      color = Colors.blue;
      bgColor = Colors.blue.shade50;
    } else if (name.contains('vacances') || name.contains('voyage')) {
      icon = Icons.flight_takeoff_rounded;
      color = Colors.orange;
      bgColor = Colors.orange.shade50;
    } else if (name.contains('donation') || name.contains('charité')) {
      icon = Icons.volunteer_activism_rounded;
      color = Colors.purple;
      bgColor = Colors.purple.shade50;
    } else if (name.contains('cadeau') || name.contains('fête')) {
      icon = Icons.card_giftcard_rounded;
      color = Colors.red;
      bgColor = Colors.red.shade50;
    } else if (name.contains('travail') || name.contains('pro')) {
      icon = Icons.work_rounded;
      color = Colors.brown;
      bgColor = Colors.brown.shade50;
    } else if (name.contains('famille') || name.contains('enfant')) {
      icon = Icons.family_restroom_rounded;
      color = Colors.teal;
      bgColor = Colors.teal.shade50;
    } else if (name.contains('tontine') || name.contains('groupe')) {
      icon = Icons.handshake_rounded;
      color = Colors.green;
      bgColor = Colors.green.shade50;
    } else if (name.contains('voiture') || name.contains('auto')) {
      icon = Icons.directions_car_rounded;
      color = Colors.indigo;
      bgColor = Colors.indigo.shade50;
    }

    if (_selectedIcon != icon || _iconColor != color) {
      setState(() {
        _selectedIcon = icon;
        _iconColor = color;
        _iconBgColor = bgColor;
      });
    }
  }

  @override
  void dispose() {
    _nameController.removeListener(_onNameChanged);
    _nameController.dispose();
    super.dispose();
  }

  void _showSavingsTypeBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Premium drag handle
                Container(
                  width: 48,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2.5),
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  'Choisissez un type d\'épargne',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF0F172A),
                    letterSpacing: -0.5,
                  ),
                ),
                const SizedBox(height: 32),
                _buildTypeOption('Non bloqué', '3.5%', const Color(0xFFF3E8FF), const Color(0xFF7E22CE), isSelected: true),
                _buildTypeOption('Bloqué 1 Mois', '3.75%', const Color(0xFFF3E8FF), const Color(0xFF7E22CE)),
                _buildTypeOption('Bloqué 3 Mois', '4.0%', const Color(0xFFDCFCE7), const Color(0xFF166534)),
                _buildTypeOption('Bloqué 6 Mois', '5.0%', const Color(0xFFDCFCE7), const Color(0xFF166534)),
                _buildTypeOption('Bloqué 1 An', '6.0%', const Color(0xFFFEF9C3), const Color(0xFF854D0E)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildTypeOption(String title, String rate, Color chipColor, Color textColor, {bool isSelected = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFF8FAFC) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? AppColors.primary.withOpacity(0.4) : Colors.grey.shade200,
          width: isSelected ? 2 : 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.pop(context); // Close bottom sheet
            // Proceed to amount screen
            Navigator.pushNamed(context, AppRoutes.epargneMontant);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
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
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: chipColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$rate intérêt annuel',
                        style: TextStyle(
                          color: textColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected ? AppColors.primary : Colors.grey.shade400,
                      width: 2,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Container(
                            width: 12,
                            height: 12,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.primary,
                            ),
                          ),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black87),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Nouveau compte',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w500, // Normalized
            fontSize: 18,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Premium Icon Selection
                      Center(
                        child: Column(
                          children: [
                            const SizedBox(height: 20),
                            Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  decoration: BoxDecoration(
                                    color: _iconBgColor,
                                    borderRadius: BorderRadius.circular(28),
                                    boxShadow: [
                                      BoxShadow(
                                        color: _iconColor.withOpacity(0.1),
                                        blurRadius: 20,
                                        offset: const Offset(0, 10),
                                      ),
                                    ],
                                  ),
                                  child: Center(
                                    child: Icon(
                                      _selectedIcon,
                                      size: 50,
                                      color: _iconColor,
                                    ),
                                  ),
                                ),
                                // Edit badge
                                Container(
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 8,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.edit_rounded,
                                    size: 16,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            TextButton(
                              onPressed: () {
                                // Add logic to change icon if needed
                              },
                              style: TextButton.styleFrom(
                                foregroundColor: AppColors.primary,
                                textStyle: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                ),
                              ),
                              child: const Text('Modifier l\'icône'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 48),
                      
                      // Premium Name Input
                      const Text(
                        'Nom du compte',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF64748B), // Slate 500
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _nameController,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF0F172A),
                        ),
                        decoration: InputDecoration(
                          hintText: 'Ex: Vacances, Voiture...',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                          contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                          filled: true,
                          fillColor: const Color(0xFFF8FAFC), // Slate 50
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide(color: AppColors.primary.withOpacity(0.4), width: 2),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),
                      
                      // Beautiful Suggestions Chips
                      Wrap(
                        spacing: 10.0,
                        runSpacing: 12.0,
                        children: _suggestions.map((suggestion) {
                          bool isSelected = _nameController.text == suggestion;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _nameController.text = suggestion;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                              decoration: BoxDecoration(
                                color: isSelected ? AppColors.primary : Colors.white,
                                borderRadius: BorderRadius.circular(20), // Pill shape
                                border: Border.all(
                                  color: isSelected ? AppColors.primary : Colors.grey.shade300,
                                  width: 1.5,
                                ),
                                boxShadow: isSelected 
                                  ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4))] 
                                  : [],
                              ),
                              child: Text(
                                suggestion,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                                  color: isSelected ? Colors.white : const Color(0xFF475569),
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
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
                      if (_nameController.text.isNotEmpty) {
                        _showSavingsTypeBottomSheet();
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Veuillez entrer un nom de compte', style: TextStyle(color: Colors.white)),
                            backgroundColor: Color(0xFF334155),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    child: const Text(
                      'Continuer',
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
      ),
    );
  }
}
