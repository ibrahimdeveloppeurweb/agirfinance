import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class MesPretsScreen extends StatelessWidget {
  const MesPretsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFF1F5F9), // Light background
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Mes Prêts',
            style: TextStyle(
              color: Color(0xFF1E293B),
              fontWeight: FontWeight.w800,
              fontSize: 20,
              letterSpacing: -0.5,
            ),
          ),
          centerTitle: true,
          bottom: const TabBar(
            labelColor: AppColors.primary,
            unselectedLabelColor: Colors.grey,
            indicatorColor: AppColors.primary,
            indicatorWeight: 3,
            labelStyle: TextStyle(fontWeight: FontWeight.bold),
            tabs: [
              Tab(text: 'En cours'),
              Tab(text: 'En attente'),
              Tab(text: 'Terminés'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _ActiveLoansTab(),
            _PendingLoansTab(),
            _CompletedLoansTab(),
          ],
        ),
      ),
    );
  }
}

class _ActiveLoansTab extends StatelessWidget {
  const _ActiveLoansTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
      physics: const BouncingScrollPhysics(),
      children: [
        _buildLoanCard(
          context,
          status: 'EN COURS',
          statusColor: Colors.green,
          icon: Icons.trending_up_rounded,
          title: 'Prêt Solidaire Groupe',
          amount: '120 000 FCFA',
          groupTotal: '600 000 FCFA',
          date: 'Prochaine échéance: 15 Août',
          progress: 0.2, // Show a small progress bar on the card
          targetRoute: '/mes_prets_details',
        ),
      ],
    );
  }
}

class _PendingLoansTab extends StatelessWidget {
  const _PendingLoansTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
      physics: const BouncingScrollPhysics(),
      children: [
        _buildLoanCard(
          context,
          status: 'EN ATTENTE',
          statusColor: Colors.orange,
          icon: Icons.hourglass_empty_rounded,
          title: 'Demande de Prêt Solidaire',
          amount: '150 000 FCFA',
          groupTotal: '750 000 FCFA',
          date: 'Soumis le 10 Juil 2026',
          subtitle: 'En attente de validation par 2 membres du groupe.',
          targetRoute: '/mes_prets_pending_details',
        ),
      ],
    );
  }
}

class _CompletedLoansTab extends StatelessWidget {
  const _CompletedLoansTab({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
      physics: const BouncingScrollPhysics(),
      children: [
        _buildLoanCard(
          context,
          status: 'TERMINÉ',
          statusColor: Colors.grey,
          icon: Icons.task_alt_rounded,
          title: 'Prêt Solidaire Groupe',
          amount: '50 000 FCFA',
          groupTotal: '250 000 FCFA',
          date: 'Remboursé le 01 Jan 2026',
          progress: 1.0,
          targetRoute: '/mes_prets_completed_details',
        ),
      ],
    );
  }
}

Widget _buildLoanCard(
  BuildContext context, {
  required String status,
  required Color statusColor,
  required IconData icon,
  required String title,
  required String amount,
  required String groupTotal,
  required String date,
  double? progress,
  String? subtitle,
  String? targetRoute,
}) {
  return GestureDetector(
    onTap: targetRoute != null
        ? () {
            Navigator.pushNamed(context, targetRoute);
          }
        : null,
    child: Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: statusColor.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
        border: Border.all(color: statusColor.withOpacity(0.2), width: 1.5),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            // Decorative background icon
            Positioned(
              right: -10,
              top: -10,
              child: Icon(
                icon,
                size: 100,
                color: statusColor.withOpacity(0.03),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(icon, size: 14, color: statusColor),
                            const SizedBox(width: 6),
                            Text(
                              status,
                              style: TextStyle(
                                color: statusColor,
                                fontSize: 11,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (targetRoute != null)
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey.shade400, size: 14),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        amount,
                        style: const TextStyle(
                          color: Color(0xFF1E293B),
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '(Moi)',
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.diversity_3, size: 14, color: Colors.black54),
                        const SizedBox(width: 6),
                        Text(
                          'Groupe: $groupTotal',
                          style: const TextStyle(
                            color: Colors.black87,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (progress != null) ...[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: statusColor.withOpacity(0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(statusColor),
                        minHeight: 6,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                  Row(
                    children: [
                      Icon(Icons.calendar_month_rounded, size: 16, color: statusColor.withOpacity(0.8)),
                      const SizedBox(width: 6),
                      Text(
                        date,
                        style: TextStyle(
                          color: statusColor.withOpacity(0.9),
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.orange.shade100),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.info_outline, size: 16, color: Colors.orange),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              subtitle,
                              style: const TextStyle(
                                color: Colors.black87,
                                fontSize: 12,
                                fontStyle: FontStyle.italic,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
