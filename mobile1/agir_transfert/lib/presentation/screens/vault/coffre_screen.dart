import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../config/routes.dart';
import '../../widgets/premium_background.dart';

class CoffreScreen extends StatefulWidget {
  const CoffreScreen({Key? key}) : super(key: key);

  @override
  State<CoffreScreen> createState() => _CoffreScreenState();
}

class _CoffreScreenState extends State<CoffreScreen> {
  bool _isBalanceVisible = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Actually, let's just make the PremiumBackground root of body.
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
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.pink[50],
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.vpn_key, size: 16, color: Colors.pink[400]),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'COFFRE',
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
              
              // Balance
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _isBalanceVisible ? '0 F' : '*** F',
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 40,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isBalanceVisible = !_isBalanceVisible;
                      });
                    },
                    child: Icon(
                      _isBalanceVisible ? Icons.visibility : Icons.visibility_off, 
                      size: 20, 
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.garder);
                      },
                      icon: const Icon(Icons.add_circle_outline, size: 20, color: Colors.white),
                      label: const Text('Garder', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
                        Navigator.pushNamed(context, AppRoutes.recuperer);
                      },
                      icon: const Icon(Icons.remove_circle_outline, size: 20, color: Colors.white),
                      label: const Text('Récuperer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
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
              const SizedBox(height: 24),
              
              // Bloquez votre Coffre Option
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
                child: ListTile(
                  leading: const Icon(Icons.lock, color: Colors.black87),
                  title: const Text(
                    'Bloquez votre Coffre',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
                  ),
                  onTap: () {},
                ),
              ),
              const SizedBox(height: 32),
              
              // Transactions List
              Container(
                padding: const EdgeInsets.only(top: 16, bottom: 8),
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
                    _buildTransactionItem('Transfert depuis coffre', '07 déc., 2025', '-355.000F', isPositive: false),
                    _buildTransactionItem('Transfert vers coffre', '04 déc., 2025', '200.000F', isPositive: true),
                    _buildTransactionItem('Transfert depuis coffre', '03 déc., 2025', '-5.000F', isPositive: false),
                    _buildTransactionItem('Transfert depuis coffre', '30 nov., 2025', '-8.000F', isPositive: false),
                    _buildTransactionItem('Transfert depuis coffre', '30 nov., 2025', '-2.000F', isPositive: false),
                    _buildTransactionItem('Transfert depuis coffre', '27 nov., 2025', '-10.000F', isPositive: false),
                    _buildTransactionItem('Transfert depuis coffre', '23 nov., 2025', '-10.000F', isPositive: false, showDivider: false),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
        ), // Close SingleChildScrollView
        ), // Close SafeArea
      ), // Close PremiumBackground
    );
  }

  Widget _buildTransactionItem(String title, String date, String amount, {required bool isPositive, bool showDivider = true}) {
    return Column(
      children: [
        ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
          leading: Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: isPositive ? Colors.pink[50] : Colors.grey[100],
              shape: BoxShape.circle,
            ),
            child: Icon(
              isPositive ? Icons.add : Icons.remove,
              color: isPositive ? Colors.pinkAccent : Colors.grey[400],
              size: 20,
            ),
          ),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15, color: Colors.black87),
          ),
          subtitle: Text(
            date,
            style: TextStyle(color: Colors.grey[500], fontSize: 13),
          ),
          trailing: Text(
            amount,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 15,
              color: Colors.black87,
            ),
          ),
        ),
        if (showDivider)
          Padding(
            padding: const EdgeInsets.only(left: 70, right: 20),
            child: Divider(height: 1, color: Colors.grey[100]),
          ),
      ],
    );
  }
}
