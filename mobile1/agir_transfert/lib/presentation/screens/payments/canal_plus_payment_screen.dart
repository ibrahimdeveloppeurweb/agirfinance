import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../config/routes.dart';
import 'canal_plus_accounts_service.dart';

class CanalPlusPaymentScreen extends StatefulWidget {
  final bool isLoan;
  
  const CanalPlusPaymentScreen({Key? key, this.isLoan = false}) : super(key: key);

  @override
  State<CanalPlusPaymentScreen> createState() => _CanalPlusPaymentScreenState();
}

class _CanalPlusPaymentScreenState extends State<CanalPlusPaymentScreen> {
  Map<String, String>? _selectedAccount;
  String? _selectedFormule;

  final List<String> _formules = [
    'Access (5.000F)',
    'Evasion (10.000F)',
    'Access+ (15.000F)',
    'Nouveau Tout Canal+ (25.000F)'
  ];

  @override
  void initState() {
    super.initState();
    _checkAndSelectDefaultAccount();
  }

  void _checkAndSelectDefaultAccount() {
    final service = CanalPlusAccountsService();
    if (service.savedAccounts.isNotEmpty) {
      setState(() {
        _selectedAccount = service.savedAccounts.first;
      });
    }
  }

  void _selectAccount() async {
    final account = await Navigator.pushNamed(
      context, 
      AppRoutes.selectCanalPlusAccount, 
      arguments: _selectedAccount
    );
    if (account != null && account is Map<String, String>) {
      setState(() {
        _selectedAccount = account;
      });
    }
  }

  void _showFormuleSelection() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Formule', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              ..._formules.map((formule) {
                final isSelected = _selectedFormule == formule;
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 24.0),
                  title: Text(formule, style: TextStyle(
                    color: isSelected ? AppColors.primary : Colors.black87,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal
                  )),
                  trailing: isSelected ? const Icon(Icons.check, color: AppColors.primary) : null,
                  onTap: () {
                    setState(() {
                      _selectedFormule = formule;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),
            ],
          ),
        );
      },
    );
  }

  void _processPayment() {
    if (_selectedAccount == null || _selectedFormule == null) return;

    final priceStr = _selectedFormule!.split('(').last.replaceAll('F)', '').replaceAll('.', '');
    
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
              _buildConfirmRow('Formule', _selectedFormule!),
              const SizedBox(height: 16),
              _buildConfirmRow('Numéro de\nréabonnement', '${_selectedAccount!['libelle']}  ${_selectedAccount!['number']}'),
              const SizedBox(height: 16),
              _buildConfirmRow('Total', '${priceStr}F'),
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
        title: const Text('Payer', style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header with Logo
                    Row(
                      children: [
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Center(
                            child: Text('CANAL+', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)),
                          ),
                        ),
                        const SizedBox(width: 16),
                        const Text('Canal+', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                      ],
                    ),
                    const SizedBox(height: 32),

                    // Numéro de réabonnement Section
                    InkWell(
                      onTap: _selectAccount,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Numéro de réabonnement', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _selectedAccount != null 
                                  ? '${_selectedAccount!['libelle']}  ${_selectedAccount!['number']}'
                                  : 'Sélectionner un compte',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: _selectedAccount != null ? Colors.black87 : Colors.grey[500]
                                ),
                              ),
                              const Icon(Icons.chevron_right, color: Colors.grey),
                            ],
                          ),
                          const SizedBox(height: 8),
                          const Divider(height: 1),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Formule Section
                    InkWell(
                      onTap: _showFormuleSelection,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Formule', style: TextStyle(color: Colors.grey, fontSize: 12)),
                          const SizedBox(height: 8),
                          Text(
                            _selectedFormule ?? 'Sélectionner une formule',
                            style: TextStyle(
                              fontSize: 16,
                              color: _selectedFormule != null ? Colors.black87 : Colors.grey[500]
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Divider(height: 1),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Bottom Action Area
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_selectedFormule != null) ...[
                    Builder(builder: (context) {
                      final priceStr = _selectedFormule!.split('(').last.replaceAll('F)', '').replaceAll('.', '');
                      final price = int.tryParse(priceStr) ?? 0;
                      final total = widget.isLoan ? price + 250 : price;
                      return Text(
                        '${total}F',
                        style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16),
                      );
                    }),
                    if (widget.isLoan)
                      const Text('(Montant total à rembourser pour ce prêt Canal+, dont 250F de frais)', style: TextStyle(color: AppColors.primary, fontSize: 12), textAlign: TextAlign.center)
                    else
                      const Text('Paiement de facture sans frais !', style: TextStyle(color: AppColors.primary, fontSize: 14)),
                  ] else ...[
                    const Text('Sélectionnez une formule', style: TextStyle(color: AppColors.primary, fontSize: 14)),
                  ],
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: (_selectedAccount != null && _selectedFormule != null) ? _processPayment : null,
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
          ],
        ),
      ),
    );
  }
}
