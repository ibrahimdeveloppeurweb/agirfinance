import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../core/theme/app_colors.dart';
import 'canal_plus_accounts_service.dart';

class AddCanalPlusAccountScreen extends StatefulWidget {
  const AddCanalPlusAccountScreen({Key? key}) : super(key: key);

  @override
  State<AddCanalPlusAccountScreen> createState() => _AddCanalPlusAccountScreenState();
}

class _AddCanalPlusAccountScreenState extends State<AddCanalPlusAccountScreen> {
  final TextEditingController _numberController = TextEditingController();
  String _selectedLabel = 'Personnaliser';
  final List<String> _labelOptions = ['Maison', 'Parents', 'Famille', 'Courant', 'Personnel', 'Kiosque', 'Personnaliser'];

  void _showCustomLabelDialog() {
    final TextEditingController customLabelController = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          contentPadding: const EdgeInsets.all(24),
          content: TextField(
            controller: customLabelController,
            decoration: const InputDecoration(
              labelText: 'Libellé',
              labelStyle: TextStyle(color: AppColors.primary),
              enabledBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
              focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: AppColors.primary, width: 2)),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('ANNULER', style: TextStyle(color: AppColors.primary)),
            ),
            TextButton(
              onPressed: () {
                if (customLabelController.text.isNotEmpty) {
                  setState(() {
                    _selectedLabel = customLabelController.text;
                  });
                }
                Navigator.pop(context);
              },
              child: const Text('OK', style: TextStyle(color: Colors.grey)),
            ),
          ],
        );
      },
    );
  }

  void _addAccount() {
    if (_numberController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Veuillez entrer un numéro de réabonnement')));
      return;
    }
    
    String finalLabel = _selectedLabel == 'Personnaliser' ? 'Compteur' : _selectedLabel;
    
    final newAccount = {
      'libelle': finalLabel,
      'number': _numberController.text.trim(),
    };
    
    CanalPlusAccountsService().savedAccounts.add(newAccount);
    
    Navigator.pop(context, newAccount);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Ajouter un compte', style: TextStyle(color: Colors.black, fontSize: 18)),
        backgroundColor: Colors.grey[200],
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                // Dropdown for Label
                GestureDetector(
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      builder: (context) {
                        return ListView.builder(
                          shrinkWrap: true,
                          itemCount: _labelOptions.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(_labelOptions[index]),
                              onTap: () {
                                Navigator.pop(context);
                                if (_labelOptions[index] == 'Personnaliser') {
                                  _showCustomLabelDialog();
                                } else {
                                  setState(() {
                                    _selectedLabel = _labelOptions[index];
                                  });
                                }
                              },
                            );
                          },
                        );
                      },
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 8),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: Colors.grey, width: 1)),
                    ),
                    child: Row(
                      children: [
                        Text(_selectedLabel, style: const TextStyle(fontSize: 16, color: Colors.black87)),
                        const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                
                // Text Field for Number
                Expanded(
                  child: TextField(
                    controller: _numberController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                    ],
                    style: const TextStyle(fontSize: 18, color: Colors.black),
                    decoration: const InputDecoration(
                      hintText: 'Numéro de réabonnement',
                      border: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
                      enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary)),
                      focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: AppColors.primary, width: 2)),
                    ),
                  ),
                ),
              ],
            ),
            
            const Spacer(),
            
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _addAccount,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  elevation: 0,
                ),
                child: const Text('Ajouter', style: TextStyle(color: Colors.white, fontSize: 18)),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
