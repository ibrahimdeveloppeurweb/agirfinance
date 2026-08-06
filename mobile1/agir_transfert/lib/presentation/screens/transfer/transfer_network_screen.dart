import 'package:flutter/material.dart';
import '../../../config/routes.dart';
import '../../widgets/premium_background.dart';

class TransferNetworkScreen extends StatelessWidget {
  const TransferNetworkScreen({Key? key}) : super(key: key);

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
          "Transfert",
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.w500),
        ),
        centerTitle: false,
      ),
      extendBodyBehindAppBar: true,
      body: PremiumBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
              padding: EdgeInsets.fromLTRB(20, 20, 20, 10),
              child: Text(
                'Transfert local',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ),
            
            // Agir
            _buildNetworkItem(
              context: context,
              iconWidget: Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Colors.black,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    'a',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
              ),
              title: 'Agir',
              subtitle: 'Gratuit',
              onTap: () {
                Navigator.pushNamed(context, AppRoutes.transferContact);
              },
            ),
            
            // Orange
            _buildNetworkItem(
              context: context,
              iconWidget: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.orange[200]!, width: 2),
                ),
                child: const Icon(Icons.call_made_rounded, color: Colors.white),
              ),
              title: 'Orange',
              subtitle: 'Transfert vers Orange Money',
              onTap: () {},
            ),
            
            // MTN
            _buildNetworkItem(
              context: context,
              iconWidget: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.yellow[600],
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    'MTN',
                    style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ),
              ),
              title: 'MTN',
              subtitle: 'Transfert vers MTN Mobile money',
              onTap: () {},
            ),
            
            // Wave
            _buildNetworkItem(
              context: context,
              iconWidget: Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Colors.cyan,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.waves, color: Colors.white),
                ),
              ),
              title: 'Wave',
              subtitle: 'Transfert vers Wave',
              onTap: () {},
            ),
            
            // Moov
            _buildNetworkItem(
              context: context,
              iconWidget: Container(
                width: 48,
                height: 48,
                decoration: const BoxDecoration(
                  color: Colors.deepOrange,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Text(
                    'Moov',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ),
              title: 'Moov',
              subtitle: 'Transfert vers Moov Money',
              onTap: () {},
              showDivider: false, // Since this is now the last item
            ),
            
            const SizedBox(height: 40),
          ],
        ),
          ),
        ),
      ),
    );
  }

  Widget _buildNetworkItem({
    required BuildContext context,
    required Widget iconWidget,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? titleColor,
    Color? subtitleColor,
    bool showDivider = true,
  }) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
            child: Row(
              children: [
                iconWidget,
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: titleColor ?? Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontSize: 14,
                          color: subtitleColor ?? Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.chevron_right, color: Colors.grey[400]),
              ],
            ),
          ),
        ),
        if (showDivider)
          Padding(
            padding: const EdgeInsets.only(left: 84.0, right: 20.0),
            child: Divider(height: 1, color: Colors.grey[200]),
          ),
      ],
    );
  }
}
