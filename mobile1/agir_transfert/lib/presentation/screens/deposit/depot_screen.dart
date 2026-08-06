import 'package:flutter/material.dart';
import '../../widgets/premium_background.dart';
import '../../../config/routes.dart';
import '../../../core/theme/app_colors.dart';

class DepotScreen extends StatelessWidget {
  const DepotScreen({Key? key}) : super(key: key);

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
          'Dépôt',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 20),
        ),
        titleSpacing: 0,
      ),
      extendBodyBehindAppBar: true,
      body: PremiumBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Par Mobile Money',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  _buildNetworkItem(
                    context,
                    'Wave',
                    '1% - Frais Opérateur',
                    AppColors.primary,
                    Icons.pets, // Placeholder for Wave penguin
                  ),
                  _buildNetworkItem(
                    context,
                    'Orange Money',
                    '1% - Frais Opérateur',
                    AppColors.primary,
                    Icons.account_balance_wallet,
                  ),
                  _buildNetworkItem(
                    context,
                    'MTN MoMo',
                    '1% - Frais Opérateur',
                    AppColors.primary,
                    Icons.phone_android,
                  ),
                  _buildNetworkItem(
                    context,
                    'Moov Money',
                    '1% - Frais Opérateur',
                    AppColors.primary,
                    Icons.monetization_on,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNetworkItem(BuildContext context, String title, String subtitle, Color color, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: ListTile(
        contentPadding: EdgeInsets.zero,
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: color.withOpacity(0.5), width: 1),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 13, color: Colors.grey[600]),
        ),
        trailing: const Icon(Icons.chevron_right, color: Colors.black54),
        onTap: () {
          Navigator.pushNamed(
            context,
            AppRoutes.depotNumber,
            arguments: {
              'networkName': title,
              'color': color,
              'icon': icon,
            },
          );
        },
      ),
    );
  }
}
