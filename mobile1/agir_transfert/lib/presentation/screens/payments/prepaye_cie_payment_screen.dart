import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import '../../../config/routes.dart';
import 'cie_accounts_service.dart';

class PrepayeCiePaymentScreen extends StatefulWidget {
  final bool isLoan;
  
  const PrepayeCiePaymentScreen({Key? key, this.isLoan = false}) : super(key: key);

  @override
  State<PrepayeCiePaymentScreen> createState() => _PrepayeCiePaymentScreenState();
}

class _PrepayeCiePaymentScreenState extends State<PrepayeCiePaymentScreen> {
  final TextEditingController _amountController = TextEditingController();
  Map<String, String>? _selectedAccount;
  final CieAccountsService _accountsService = CieAccountsService();

  @override
  void initState() {
    super.initState();
    _checkAndSelectDefaultAccount();
    _amountController.addListener(() {
      setState(() {}); // Trigger rebuild to update amount display
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  void _checkAndSelectDefaultAccount() {
    if (_accountsService.savedAccounts.isNotEmpty) {
      setState(() {
        _selectedAccount = _accountsService.savedAccounts.first;
      });
    }
  }

  void _handleAccountSelection() async {
    if (_accountsService.savedAccounts.isEmpty) {
      // Go to add account
      final newAccount = await Navigator.pushNamed(context, AppRoutes.addAccount);
      if (newAccount != null && newAccount is Map<String, String>) {
        setState(() {
          _selectedAccount = newAccount;
        });
      }
    } else {
      // Go to select account
      final selected = await Navigator.pushNamed(
        context, 
        AppRoutes.selectAccount,
        arguments: _selectedAccount,
      );
      if (selected != null && selected is Map<String, String>) {
        setState(() {
          _selectedAccount = selected;
        });
      }
    }
  }

  void _processPayment() {
    if (_selectedAccount == null || _amountController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Veuillez sélectionner un compteur et saisir un montant.', style: TextStyle(color: Colors.white)), backgroundColor: Colors.red),
      );
      return;
    }

    final amountStr = _amountController.text.replaceAll(' ', '');
    final amount = int.tryParse(amountStr) ?? 0;
    final kWh = (amount / 100).toStringAsFixed(0); // Simulate kWh calculation

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Confirmer le Paiement', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black)),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildConfirmRow('Quantité d\'énergie', '$kWh kWh'),
              const SizedBox(height: 16),
              _buildConfirmRow('Référence ou Numéro\nCompteur', '${_selectedAccount!['libelle']}  ${_selectedAccount!['number']}'),
              const SizedBox(height: 16),
              _buildConfirmRow('Type de paiement', 'Achat de Recharge\nd\'Énergie Prépayée'),
              const SizedBox(height: 16),
              _buildConfirmRow('Total', '${amount}F'),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context); // Close bottom sheet
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Paiement réussi !', style: TextStyle(color: Colors.white)),
                        backgroundColor: Colors.green,
                      ),
                    );
                    Navigator.pop(context); // Go back
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    elevation: 0,
                  ),
                  child: const Text('Confirmer', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildConfirmRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Text(label, style: const TextStyle(color: Colors.grey, fontSize: 14)),
        ),
        Expanded(
          flex: 3,
          child: Text(value, textAlign: TextAlign.right, style: const TextStyle(color: Colors.black87, fontSize: 14, fontWeight: FontWeight.w500)),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Payer', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: Center(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('C', style: TextStyle(color: Colors.orange[700], fontSize: 12, fontWeight: FontWeight.bold)),
                        Text('IE', style: TextStyle(color: Colors.green[700], fontSize: 12, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                const Text(
                  'Prépayé CIE',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Reference Field
            const Text('Référence ou Numéro Compteur', style: TextStyle(color: Colors.grey, fontSize: 12)),
            InkWell(
              onTap: _handleAccountSelection,
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: const BoxDecoration(
                  border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    if (_selectedAccount != null) ...[
                      Row(
                        children: [
                          Text(_selectedAccount!['libelle']!, style: const TextStyle(fontSize: 16, color: Colors.black87)),
                          const SizedBox(width: 12),
                          Text(_selectedAccount!['number']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black)),
                        ],
                      )
                    ] else ...[
                      const Text('Sélectionner ou ajouter un compteur', style: TextStyle(fontSize: 16, color: Colors.black54)),
                    ],
                    const Icon(Icons.chevron_right, color: Colors.grey),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Type de paiement
            const Text('Type de paiement', style: TextStyle(color: Colors.grey, fontSize: 12)),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              width: double.infinity,
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.grey, width: 0.5)),
              ),
              child: const Text(
                "Achat de Recharge d'Énergie Prépayée",
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),
            ),
            const SizedBox(height: 24),

            // Montant
            const Text('Montant', style: TextStyle(color: AppColors.primary, fontSize: 12)),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: const TextStyle(fontSize: 20),
              onChanged: (value) {
                setState(() {}); // Force UI update on every keystroke
              },
              decoration: const InputDecoration(
                border: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary, width: 2)),
              ),
            ),
            
            const Spacer(),

            // Summary and Button
            Center(
              child: Column(
                children: [
                  Builder(
                    builder: (context) {
                      final baseAmount = int.tryParse(_amountController.text.replaceAll(' ', '')) ?? 0;
                      final totalAmount = widget.isLoan ? baseAmount + 250 : baseAmount;
                      
                      return Column(
                        children: [
                          Text(
                            '${totalAmount}F', 
                            style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16)
                          ),
                          if (widget.isLoan)
                            const Text('(Montant total à rembourser pour ce prêt énergie, dont 250F de frais)', style: TextStyle(color: AppColors.primary, fontSize: 12), textAlign: TextAlign.center)
                          else
                            const Text('Paiement de facture sans frais !', style: TextStyle(color: AppColors.primary, fontSize: 14)),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: (_selectedAccount != null && (int.tryParse(_amountController.text.replaceAll(' ', '')) ?? 0) >= 500) ? _processPayment : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        disabledBackgroundColor: Colors.grey[300],
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                        elevation: 0,
                      ),
                      child: const Text('Payer', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
