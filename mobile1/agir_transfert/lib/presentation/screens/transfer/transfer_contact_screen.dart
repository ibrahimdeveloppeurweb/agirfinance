import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../core/theme/app_colors.dart';
import '../../../config/routes.dart';

import '../../../core/services/contact_service.dart';

class TransferContactScreen extends StatefulWidget {
  const TransferContactScreen({Key? key}) : super(key: key);

  @override
  State<TransferContactScreen> createState() => _TransferContactScreenState();
}

class _TransferContactScreenState extends State<TransferContactScreen> {
  String _searchQuery = '';
  
  @override
  void initState() {
    super.initState();
    // Only fetch if not already in cache. No forceRefresh to avoid UI freezing.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ContactService().fetchContacts();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Envoyer de l'Argent",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 18),
        ),
        centerTitle: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
              // Search Input "À"
              TextField(
                onChanged: (value) {
                  setState(() {
                    _searchQuery = value.toLowerCase();
                  });
                },
                decoration: InputDecoration(
                  hintText: 'À (Rechercher un nom ou un numéro)',
                  hintStyle: TextStyle(color: Colors.grey[400], fontSize: 16),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey[300]!),
                  ),
                  focusedBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(color: AppColors.primary),
                  ),
                  prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                ),
              ),
              const SizedBox(height: 16),
              
              // Contacts List
              Expanded(
                child: AnimatedBuilder(
                animation: ContactService(),
                builder: (context, child) {
                  final service = ContactService();
                  
                  if (service.permissionDenied) {
                    return ListView(
                      children: [
                        _buildOptionsHeader(context),
                        Center(
                          child: Column(
                            children: [
                              const Icon(Icons.contacts, size: 48, color: Colors.grey),
                              const SizedBox(height: 16),
                              const Text("Autorisation refusée. Veuillez autoriser l'accès aux contacts dans les paramètres.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey)),
                              const SizedBox(height: 16),
                              ElevatedButton(
                                onPressed: () => openAppSettings(),
                                child: const Text('Ouvrir les paramètres'),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }
                  
                  if (service.contacts == null) {
                    return ListView(
                      children: [
                        _buildOptionsHeader(context),
                        const Padding(
                          padding: EdgeInsets.only(top: 40.0),
                          child: Center(child: CircularProgressIndicator(color: AppColors.primary)),
                        ),
                      ],
                    );
                  }
                  
                  List<Contact> displayContacts = service.contacts!;
                  if (_searchQuery.isNotEmpty) {
                    displayContacts = displayContacts.where((c) {
                      final nameMatch = c.displayName.toLowerCase().contains(_searchQuery);
                      final phoneMatch = c.phones.any((p) => p.number.replaceAll(RegExp(r'\s+|-'), '').contains(_searchQuery));
                      return nameMatch || phoneMatch;
                    }).toList();
                  }
                  
                  if (displayContacts.isEmpty) {
                    return ListView(
                      children: [
                        _buildOptionsHeader(context),
                        const Padding(
                          padding: EdgeInsets.all(40.0),
                          child: Center(
                            child: Text('Aucun contact trouvé', style: TextStyle(color: Colors.grey)),
                          ),
                        ),
                      ],
                    );
                  }
                  
                  return ListView.builder(
                    itemCount: displayContacts.length + 1,
                    itemBuilder: (context, index) {
                      if (index == 0) return _buildOptionsHeader(context);
                      final contact = displayContacts[index - 1];
                      String phone = '';
                      if (contact.phones.isNotEmpty) {
                        phone = contact.phones.first.number;
                      }
                      return _buildContactItem(contact.displayName, phone);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionsHeader(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Enter New Number Option
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.transferNewNumber);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white),
                ),
                const SizedBox(width: 16),
                const Text(
                  'Saisir un nouveau numéro',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
                ),
              ],
            ),
          ),
        ),
        
        // Scan to Send Option
        InkWell(
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.qrScanner);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12.0),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.transparent),
                  ),
                  child: Icon(Icons.qr_code_scanner, color: AppColors.primary, size: 30),
                ),
                const SizedBox(width: 16),
                const Text(
                  'Scanner pour envoyer',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
                ),
              ],
            ),
          ),
        ),
        
        const SizedBox(height: 24),
        const Text(
          'Contacts',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildContactItem(String name, String phone) {
    return InkWell(
      onTap: () {
        Navigator.pushNamed(
          context, 
          AppRoutes.transferAmount, 
          arguments: {
            'name': name,
            'phone': phone,
          },
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.grey[200],
              radius: 20,
              child: Icon(Icons.person, color: Colors.grey[400]),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    phone,
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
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
