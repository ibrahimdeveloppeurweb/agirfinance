import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../core/theme/app_colors.dart';
import '../../../config/routes.dart';

class VoyageSummaryScreen extends StatelessWidget {
  const VoyageSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final String departure = args['departure'];
    final String arrival = args['arrival'];
    final DateTime date = args['date'];
    final DateTime? returnDate = args['returnDate'];
    final bool isRoundTrip = args['isRoundTrip'] ?? false;
    final int passengers = args['passengers'];
    final int pricePerTicket = args['pricePerTicket'];
    
    final int totalPrice = passengers * pricePerTicket * (isRoundTrip ? 2 : 1);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Récapitulatif'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Vérifiez vos informations',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 24),

            // Trajet
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Départ', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                      Text('Arrivée', style: TextStyle(color: Colors.grey[600], fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(departure, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                      const Icon(Icons.arrow_forward_rounded, color: AppColors.primary),
                      Text(arrival, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    ],
                  ),
                  const Divider(height: 32),
                  _buildDetailRow('Trajet', isRoundTrip ? 'Aller-retour' : 'Aller simple'),
                  const SizedBox(height: 12),
                  _buildDetailRow('Aller', DateFormat('dd MMM yyyy', 'fr_FR').format(date)),
                  if (isRoundTrip && returnDate != null) ...[
                    const SizedBox(height: 12),
                    _buildDetailRow('Retour', DateFormat('dd MMM yyyy', 'fr_FR').format(returnDate)),
                  ],
                  const SizedBox(height: 12),
                  _buildDetailRow('Billets', '${passengers * (isRoundTrip ? 2 : 1)} Billet${(passengers * (isRoundTrip ? 2 : 1)) > 1 ? 's' : ''}'),
                  const SizedBox(height: 12),
                  _buildDetailRow('Classe', 'Standard'),
                ],
              ),
            ),

            const SizedBox(height: 24),
            
            // Facturation
            const Text(
              'Facturation',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[50],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.grey[200]!),
              ),
              child: Column(
                children: [
                  _buildDetailRow('Prix unitaire', '${NumberFormat.currency(locale: 'fr_FR', symbol: 'F', decimalDigits: 0).format(pricePerTicket)}'),
                  const SizedBox(height: 12),
                  _buildDetailRow('Frais de service', '0 F (AGIR)'),
                  const Divider(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Total à payer', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      Text(
                        NumberFormat.currency(locale: 'fr_FR', symbol: 'F', decimalDigits: 0).format(totalPrice),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: AppColors.primary),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
            
            // Bouton Payer
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Si on le souhaite, demander le PIN ici.
                  // Pour l'instant on simule le succès directement.
                  Navigator.pushReplacementNamed(context, AppRoutes.voyageSuccess, arguments: args);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Confirmer et Payer', style: TextStyle(fontSize: 18, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 15)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
      ],
    );
  }
}
