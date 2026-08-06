import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';

class RibBottomSheet extends StatelessWidget {
  const RibBottomSheet({Key? key}) : super(key: key);

  void _copyToClipboard(BuildContext context, String text, String message) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        backgroundColor: Colors.teal.shade700,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: Text(
                      "RELEVÉ D'IDENTITÉ BANCAIRE",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF0F3A4B), // Dark blue/green from mockup
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: Color(0xFF0F3A4B),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Info
              const Text('Banque', style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 2),
              const Text('SGCI (SOCIÉTÉ GÉNÉRALE CÔTE D\'IVOIRE)', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF0F3A4B))),
              const SizedBox(height: 16),
              
              const Text('Client', style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 2),
              const Text('Cisse Ibrahim', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF0F3A4B))),
              const SizedBox(height: 24),

              // RIB Details
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        _buildDetailBox('Code\nBanque', 'CI201', flex: 3),
                        const SizedBox(width: 6),
                        _buildDetailBox('Code\nAgence', '01001', flex: 3),
                        const SizedBox(width: 6),
                        _buildDetailBox('Numéro\nde compte', '117043841575', flex: 5),
                        const SizedBox(width: 6),
                        _buildDetailBox('Clé\nRIB', '73', flex: 2),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  _buildCopyButton(context, 'CI201 01001 117043841575 73', 'RIB copié !'),
                ],
              ),
              const SizedBox(height: 24),

              // IBAN
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildDetailBox('IBAN', 'CI93 CI201 01001 117043841575 73'),
                  const SizedBox(width: 12),
                  _buildCopyButton(context, 'CI93 CI201 01001 117043841575 73', 'IBAN copié !'),
                ],
              ),
              const SizedBox(height: 24),

              // BIC / SWIFT
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildDetailBox('BIC / SWIFT', 'BDAJCIAB'),
                  const SizedBox(width: 12),
                  _buildCopyButton(context, 'BDAJCIAB', 'BIC/SWIFT copié !'),
                ],
              ),
              const SizedBox(height: 40),

              // Share Button
              Center(
                child: SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Implement share logic
                    },
                    icon: const Icon(Icons.share, color: Colors.green),
                    label: const Text(
                      'Partager',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green.withOpacity(0.15),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(27),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Footer
              Center(
                child: Column(
                  children: [
                    const Text(
                      'En partenariat avec',
                      style: TextStyle(color: Colors.black54, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'AGIR',
                          style: TextStyle(color: Colors.orange.shade700, fontWeight: FontWeight.w900, fontSize: 18),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          'FINANCE',
                          style: TextStyle(color: Color(0xFF0F3A4B), fontWeight: FontWeight.w900, fontSize: 18),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailBox(String label, String value, {int flex = 1}) {
    return Expanded(
      flex: flex,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.2),
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 12),
            width: double.infinity,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade400, width: 1.0),
              borderRadius: BorderRadius.circular(12),
            ),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F3A4B),
                  fontSize: 15,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCopyButton(BuildContext context, String valueToCopy, String successMessage) {
    return InkWell(
      onTap: () => _copyToClipboard(context, valueToCopy, successMessage),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12.0),
        child: Icon(
          Icons.copy,
          color: const Color(0xFF0F3A4B).withOpacity(0.8),
          size: 26,
        ),
      ),
    );
  }
}
