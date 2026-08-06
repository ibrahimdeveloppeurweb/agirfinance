import 'package:flutter/material.dart';
import '../../../config/routes.dart';
import '../../../core/theme/app_colors.dart';
import 'canal_plus_accounts_service.dart';

class SelectCanalPlusAccountScreen extends StatefulWidget {
  final Map<String, String>? selectedAccount;

  const SelectCanalPlusAccountScreen({Key? key, this.selectedAccount}) : super(key: key);

  @override
  State<SelectCanalPlusAccountScreen> createState() => _SelectCanalPlusAccountScreenState();
}

class _SelectCanalPlusAccountScreenState extends State<SelectCanalPlusAccountScreen> {
  final CanalPlusAccountsService _accountsService = CanalPlusAccountsService();
  Map<String, String>? _currentSelection;

  @override
  void initState() {
    super.initState();
    _currentSelection = widget.selectedAccount;
  }

  void _onAccountSelected(Map<String, String> account) {
    setState(() {
      _currentSelection = account;
    });
    // Return selected account after a small delay for animation
    Future.delayed(const Duration(milliseconds: 200), () {
      Navigator.pop(context, account);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Sélectionner un compte', style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: _accountsService.savedAccounts.length,
              separatorBuilder: (context, index) => const Divider(height: 1, indent: 16, endIndent: 16),
              itemBuilder: (context, index) {
                final account = _accountsService.savedAccounts[index];
                final isSelected = _currentSelection != null && _currentSelection!['number'] == account['number'];

                return ListTile(
                  title: Row(
                    children: [
                      Text(
                        account['libelle']!,
                        style: const TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.keyboard_arrow_down, size: 16, color: Colors.grey),
                      const SizedBox(width: 16),
                      Text(
                        account['number']!,
                        style: const TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                    ],
                  ),
                  trailing: isSelected 
                    ? const Icon(Icons.check_circle, color: AppColors.primary)
                    : const Icon(Icons.radio_button_unchecked, color: Colors.grey),
                  onTap: () => _onAccountSelected(account),
                );
              },
            ),
          ),
          
          // Ajouter un compte
          const Divider(height: 1, indent: 16, endIndent: 16),
          InkWell(
            onTap: () async {
              final newAccount = await Navigator.pushNamed(context, AppRoutes.addCanalPlusAccount);
              if (newAccount != null && newAccount is Map<String, String>) {
                Navigator.pop(context, newAccount);
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
              child: Row(
                children: [
                  Icon(Icons.add, color: Colors.grey[600], size: 20),
                  const SizedBox(width: 12),
                  Text('Ajouter un compte', style: TextStyle(color: Colors.grey[600], fontSize: 16)),
                ],
              ),
            ),
          ),
          const SafeArea(child: SizedBox(height: 16)),
        ],
      ),
    );
  }
}
