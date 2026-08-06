import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../widgets/premium_background.dart';

class CartesScreen extends StatefulWidget {
  const CartesScreen({Key? key}) : super(key: key);

  @override
  State<CartesScreen> createState() => _CartesScreenState();
}

class _CartesScreenState extends State<CartesScreen> {
  bool _isCardLocked = false;
  bool _isCardInfoVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 24),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: PremiumBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.credit_card, size: 16, color: Colors.purple[200]),
                  const SizedBox(width: 8),
                  const Text(
                    'CARTE PRÉPAYÉE',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                '60.000 F',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 24),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, '/recharger_carte');
                      },
                      icon: const Icon(Icons.add_circle_outline, size: 20),
                      label: const Text('Recharger', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, '/retirer_carte');
                      },
                      icon: const Icon(Icons.remove_circle_outline, size: 20),
                      label: const Text('Retirer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              
              // Card and Eye Icon
              Stack(
                clipBehavior: Clip.none,
                children: [
                  // The Card
                  Opacity(
                    opacity: _isCardLocked ? 0.6 : 1.0, // Dim card if locked
                    child: Container(
                      width: double.infinity,
                      height: 220,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: _isCardLocked ? Colors.grey[600] : AppColors.primary,
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: (_isCardLocked ? Colors.grey : AppColors.primary).withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Logos
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  // Placeholder for penguin/wave logo
                                  Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: const BoxDecoration(
                                      color: Colors.black,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(Icons.pets, color: Colors.white, size: 14),
                                  ),
                                  const SizedBox(width: 8),
                                  const Text(
                                    'Agir',
                                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                              const Text(
                                'Partenaire',
                                style: TextStyle(color: Colors.white, fontSize: 14, fontStyle: FontStyle.italic),
                              ),
                            ],
                          ),
                          
                          // Name
                          const Text(
                            'Abdoulaye Ndiaye',
                            style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
                          ),
                          
                          // Card Number
                          Row(
                            children: [
                              Text(
                                _isCardInfoVisible ? '4562  1234  8910  3849' : '****  ****  ****  ****',
                                style: const TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 2),
                              ),
                              const SizedBox(width: 12),
                              Icon(Icons.copy, color: Colors.white.withOpacity(0.8), size: 18),
                            ],
                          ),
                          
                          // Bottom row (EXP, CVV, VISA)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'EXP',
                                        style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 10, fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        _isCardInfoVisible ? '12/28' : '**/**',
                                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 32),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'CVV',
                                        style: TextStyle(color: Colors.white.withOpacity(0.8), fontSize: 10, fontWeight: FontWeight.bold),
                                      ),
                                      Text(
                                        _isCardInfoVisible ? '123' : '***',
                                        style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              // VISA Text Placeholder
                              const Text(
                                'VISA',
                                style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, fontStyle: FontStyle.italic),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  // Eye Icon overlapping
                  Positioned(
                    top: -10,
                    right: -10,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          _isCardInfoVisible = !_isCardInfoVisible;
                        });
                      },
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          _isCardInfoVisible ? Icons.visibility_off : Icons.remove_red_eye, 
                          color: Colors.black54, 
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              
              // Settings Menu
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.03),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildMenuItem(
                      Icons.currency_exchange,
                      'Convertisseur de devise',
                      onTap: () {},
                    ),
                    _buildMenuItem(
                      _isCardLocked ? Icons.lock_open : Icons.lock_outline,
                      _isCardLocked ? 'Déverrouiller la carte' : 'Verrouiller la carte',
                      iconColor: _isCardLocked ? Colors.green : Colors.red,
                      onTap: () {
                        setState(() {
                          _isCardLocked = !_isCardLocked;
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(_isCardLocked ? 'Carte verrouillée' : 'Carte déverrouillée'),
                            duration: const Duration(seconds: 2),
                            backgroundColor: _isCardLocked ? Colors.red : Colors.green,
                          ),
                        );
                      },
                    ),
                    _buildMenuItem(
                      Icons.settings_outlined,
                      'Paramètres',
                      onTap: () {},
                      showDivider: false,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),

              // Transactions liées à la carte
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Transactions Récentes',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[800],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              
              // 5 Mock Transactions
              _buildTransactionItem('Netflix', 'Paiement en ligne', '- 4.500 F', Icons.live_tv, Colors.red),
              _buildTransactionItem('Auchan', 'Paiement TPE', '- 12.300 F', Icons.shopping_cart, Colors.orange),
              _buildTransactionItem('Recharge Carte', 'Dépôt', '+ 20.000 F', Icons.add_circle, Colors.green),
              _buildTransactionItem('Uber', 'Paiement en ligne', '- 3.500 F', Icons.local_taxi, Colors.blue),
              _buildTransactionItem('Spotify', 'Paiement en ligne', '- 1.500 F', Icons.music_note, Colors.purple),
              
              const SizedBox(height: 32),
            ],
          ),
        ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(IconData icon, String title, {required VoidCallback onTap, bool showDivider = true, Color? iconColor}) {
    return Column(
      children: [
        ListTile(
          leading: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: (iconColor ?? Colors.black87).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor ?? Colors.black87),
          ),
          title: Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
          ),
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        ),
        if (showDivider)
          Padding(
            padding: const EdgeInsets.only(left: 70, right: 20),
            child: Divider(height: 1, color: Colors.grey[100]),
          ),
      ],
    );
  }

  Widget _buildTransactionItem(String title, String subtitle, String amount, IconData icon, Color color) {
    bool isPositive = amount.startsWith('+');
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey[600], fontSize: 13),
        ),
        trailing: Text(
          amount,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: isPositive ? Colors.green[700] : Colors.black87,
          ),
        ),
      ),
    );
  }
}
