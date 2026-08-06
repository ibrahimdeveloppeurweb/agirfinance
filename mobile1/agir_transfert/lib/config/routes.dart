import 'package:flutter/material.dart';
import '../presentation/screens/auth/phone_entry_screen.dart';
import '../presentation/screens/auth/otp_validation_screen.dart';
import '../presentation/screens/auth/pin_entry_screen.dart';
import '../presentation/screens/home/dashboard_screen.dart';
import '../presentation/screens/transfer/transfer_contact_screen.dart';
import '../presentation/screens/transfer/transfer_new_number_screen.dart';
import '../presentation/screens/transfer/transfer_amount_screen.dart';
import '../presentation/screens/transfer/transfer_network_screen.dart';
import '../presentation/screens/transfer/qr_scanner_screen.dart';
import '../presentation/screens/payments/factures_screen.dart';
import '../presentation/screens/payments/prepaye_cie_payment_screen.dart';
import '../presentation/screens/payments/canal_plus_payment_screen.dart';
import '../presentation/screens/payments/add_account_screen.dart';
import '../presentation/screens/payments/select_account_screen.dart';
import '../presentation/screens/payments/add_canal_plus_account_screen.dart';
import '../presentation/screens/payments/select_canal_plus_account_screen.dart';
import '../presentation/screens/cards/cartes_screen.dart';
import '../presentation/screens/cards/recharger_carte_screen.dart';
import '../presentation/screens/cards/retirer_carte_screen.dart';
import '../presentation/screens/deposit/depot_screen.dart';
import '../presentation/screens/deposit/depot_number_screen.dart';
import '../presentation/screens/deposit/depot_amount_screen.dart';
import '../presentation/screens/savings/epargne_home_screen.dart';
import '../presentation/screens/savings/epargne_nouveau_compte_screen.dart';
import '../presentation/screens/savings/epargne_montant_screen.dart';
import '../presentation/screens/savings/epargne_details_screen.dart';
import '../presentation/screens/vault/coffre_screen.dart';
import '../presentation/screens/vault/garder_screen.dart';
import '../presentation/screens/vault/recuperer_screen.dart';
import '../presentation/screens/bank/banque_screen.dart';
import '../presentation/screens/tontine/tontine_home_screen.dart';
import '../presentation/screens/tontine/tontine_create_screen.dart';
import '../presentation/screens/tontine/tontine_join_screen.dart';
import '../presentation/screens/tontine/tontine_details_screen.dart';
import '../presentation/screens/loan/loan_onboarding_welcome_screen.dart';
import '../presentation/screens/loan/loan_onboarding_group_screen.dart';
import '../presentation/screens/loan/loan_onboarding_guarantor_screen.dart';
import '../presentation/screens/loan/loan_onboarding_dossier_screen.dart';
import '../presentation/screens/loan/loan_onboarding_pin_screen.dart';
import '../presentation/screens/loan/loan_onboarding_success_screen.dart';
import '../presentation/screens/loan/pret_flash_screen.dart';
import '../presentation/screens/loan/mes_prets_screen.dart';
import '../presentation/screens/loan/mes_prets_details_screen.dart';
import '../presentation/screens/loan/mes_prets_pending_details_screen.dart';
import '../presentation/screens/loan/mes_prets_completed_details_screen.dart';
import '../presentation/screens/agences/agences_screen.dart';
import '../presentation/screens/profile/profile_screen.dart';
import '../presentation/screens/profile/settings_screen.dart';
import '../presentation/screens/voyage/voyage_home_screen.dart';
import '../presentation/screens/voyage/voyage_summary_screen.dart';
import '../presentation/screens/voyage/voyage_success_screen.dart';

class AppRoutes {
  static const String phoneEntry = '/phone_entry';
  static const String otpValidation = '/otp_validation';
  static const String pinEntry = '/pin_entry';
  static const String dashboard = '/dashboard';
  static const String transferNetwork = '/transfer_network';
  static const String transferContact = '/transfer_contact';
  static const String transferNewNumber = '/transfer_new_number';
  static const String transferAmount = '/transfer_amount';
  static const String qrScanner = '/qr_scanner';
  static const String factures = '/factures';
  static const String prepayeCie = '/prepaye_cie';
  static const String canalPlus = '/canal_plus';
  static const String addAccount = '/add_account';
  static const String selectCanalPlusAccount = '/select_canal_plus_account';
  static const String addCanalPlusAccount = '/add_canal_plus_account';
  static const String cartes = '/cartes';
  static const String rechargerCarte = '/recharger_carte';
  static const String retirerCarte = '/retirer_carte';
  static const String depot = '/depot';
  static const String depotNumber = '/depot_number';
  static const String depotAmount = '/depot_amount';

  // Epargne (Savings) Routes
  static const String epargneHome = '/epargne_home';
  static const String epargneNouveauCompte = '/epargne_nouveau_compte';
  static const String epargneMontant = '/epargne_montant';
  static const String epargneDetails = '/epargne_details';

  // Tontine Routes
  static const String tontineHome = '/tontine_home';
  static const String tontineCreate = '/tontine_create';
  static const String tontineJoin = '/tontine_join';
  static const String tontineDetails = '/tontine_details';

  // Loan Onboarding Routes
  static const String loanWelcome = '/loan_welcome';
  static const String loanGroup = '/loan_group';
  static const String loanGuarantor = '/loan_guarantor';
  static const String loanDossier = '/loan_dossier';
  static const String loanPin = '/loan_pin';
  static const String loanSuccess = '/loan_success';
  static const String mesPrets = '/mes_prets';
  static const String mesPretsDetails = '/mes_prets_details';
  static const String mesPretsPendingDetails = '/mes_prets_pending_details';
  static const String mesPretsCompletedDetails = '/mes_prets_completed_details';

  static const String coffre = '/coffre';
  static const String garder = '/garder';
  static const String recuperer = '/recuperer';
  static const String loanCompletedDetails = '/loan_completed_details';
  static const String banque = '/banque';
  static const String agences = '/agences';
  static const String profile = '/profile';
  static const String settings = '/settings';
  
  // Voyage routes
  static const String voyageHome = '/voyage_home';
  static const String voyageSummary = '/voyage_summary';
  static const String voyageSuccess = '/voyage_success';
  
  // Pret flash
  static const String pretFlash = '/pret_flash';
  
  // Prepaye CIE
  static const String selectAccount = '/select_account';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
      case phoneEntry:
        return MaterialPageRoute(builder: (_) => const PhoneEntryScreen());
      case otpValidation:
        final args = settings.arguments as Map<String, dynamic>?;
        final phoneNumber = args?['phoneNumber'] ?? '';
        return MaterialPageRoute(builder: (_) => OtpValidationScreen(phoneNumber: phoneNumber));
      case pinEntry:
        final args = settings.arguments as Map<String, dynamic>?;
        final phoneNumber = args?['phoneNumber'] ?? '';
        return MaterialPageRoute(builder: (_) => PinEntryScreen(phoneNumber: phoneNumber));
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case transferNetwork:
        return MaterialPageRoute(builder: (_) => const TransferNetworkScreen());
      case transferContact:
        return MaterialPageRoute(builder: (_) => const TransferContactScreen());
      case transferNewNumber:
        return MaterialPageRoute(builder: (_) => const TransferNewNumberScreen());
      case transferAmount:
        final args = settings.arguments as Map<String, dynamic>?;
        final name = args?['name'];
        final phone = args?['phone'] ?? '';
        return MaterialPageRoute(builder: (_) => TransferAmountScreen(name: name, phone: phone));
      case qrScanner:
        return MaterialPageRoute(builder: (_) => const QrScannerScreen());
      case cartes:
        return MaterialPageRoute(builder: (_) => const CartesScreen());
      case rechargerCarte:
        return MaterialPageRoute(builder: (_) => const RechargerCarteScreen());
      case retirerCarte:
        return MaterialPageRoute(builder: (_) => const RetirerCarteScreen());
      case depot:
        return MaterialPageRoute(builder: (_) => const DepotScreen());
      case depotNumber:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => DepotNumberScreen(
            networkName: args?['networkName'] ?? 'Wave',
            color: args?['color'] ?? Colors.cyan,
            icon: args?['icon'] ?? Icons.pets,
          ),
        );
      case depotAmount:
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(
          builder: (_) => DepotAmountScreen(
            networkName: args?['networkName'] ?? 'Wave',
            phone: args?['phone'] ?? '+225 00000000',
            color: args?['color'] ?? Colors.cyan,
            icon: args?['icon'] ?? Icons.pets,
          ),
        );
      
      // Epargne
      case epargneHome:
        return MaterialPageRoute(builder: (_) => const EpargneHomeScreen());
      case epargneNouveauCompte:
        return MaterialPageRoute(builder: (_) => const EpargneNouveauCompteScreen());
      case epargneMontant:
        return MaterialPageRoute(builder: (_) => const EpargneMontantScreen());
      case epargneDetails:
        return MaterialPageRoute(builder: (_) => const EpargneDetailsScreen());

      // Tontine
      case tontineHome:
        return MaterialPageRoute(builder: (_) => const TontineHomeScreen());
      case tontineCreate:
        return MaterialPageRoute(builder: (_) => const TontineCreateScreen());
      case tontineJoin:
        return MaterialPageRoute(builder: (_) => const TontineJoinScreen());
      case tontineDetails:
        return MaterialPageRoute(builder: (_) => const TontineDetailsScreen());

      // Loan Onboarding
      case loanWelcome:
        return MaterialPageRoute(builder: (_) => const LoanOnboardingWelcomeScreen());
      case loanGroup:
        return MaterialPageRoute(builder: (_) => const LoanOnboardingGroupScreen());
      case loanGuarantor:
        return MaterialPageRoute(builder: (_) => const LoanOnboardingGuarantorScreen());
      case loanDossier:
        return MaterialPageRoute(builder: (_) => const LoanOnboardingDossierScreen());
      case loanPin:
        return MaterialPageRoute(builder: (_) => const LoanOnboardingPinScreen());
      case loanSuccess:
        return MaterialPageRoute(builder: (_) => const LoanOnboardingSuccessScreen());
      case mesPrets:
        return MaterialPageRoute(builder: (_) => const MesPretsScreen());
      case mesPretsDetails:
        return MaterialPageRoute(builder: (_) => const MesPretsDetailsScreen());
      case mesPretsPendingDetails:
        return MaterialPageRoute(builder: (_) => const MesPretsPendingDetailsScreen());
      case mesPretsCompletedDetails:
        return MaterialPageRoute(builder: (_) => const MesPretsCompletedDetailsScreen());

      case coffre:
        return MaterialPageRoute(builder: (_) => const CoffreScreen());
      case garder:
        return MaterialPageRoute(builder: (_) => const GarderScreen());
      case recuperer:
        return MaterialPageRoute(builder: (_) => const RecupererScreen());
      case banque:
        return MaterialPageRoute(builder: (_) => const BanqueScreen());
      case agences:
        return MaterialPageRoute(builder: (_) => const AgencesScreen());
      case pretFlash:
        return MaterialPageRoute(builder: (_) => const PretFlashScreen());
      case AppRoutes.factures:
        return MaterialPageRoute(builder: (_) => const FacturesScreen());
      case AppRoutes.prepayeCie:
        final args = settings.arguments as Map<String, dynamic>?;
        final isLoan = args?['isLoan'] ?? false;
        return MaterialPageRoute(builder: (_) => PrepayeCiePaymentScreen(isLoan: isLoan));
      case AppRoutes.canalPlus:
        final args = settings.arguments as Map<String, dynamic>?;
        final isLoan = args?['isLoan'] ?? false;
        return MaterialPageRoute(builder: (_) => CanalPlusPaymentScreen(isLoan: isLoan));
      case AppRoutes.addAccount:
        return MaterialPageRoute(builder: (_) => const AddAccountScreen());
      case AppRoutes.addCanalPlusAccount:
        return MaterialPageRoute(builder: (_) => const AddCanalPlusAccountScreen());
      case AppRoutes.selectCanalPlusAccount:
        final selectedAccount = settings.arguments as Map<String, String>?;
        return MaterialPageRoute(
          builder: (_) => SelectCanalPlusAccountScreen(selectedAccount: selectedAccount),
        );
      case selectAccount:
        final selectedAccount = settings.arguments as Map<String, String>?;
        return MaterialPageRoute(builder: (_) => SelectAccountScreen(selectedAccount: selectedAccount));
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());
      case voyageHome:
        return MaterialPageRoute(builder: (_) => const VoyageHomeScreen());
      case voyageSummary:
        return MaterialPageRoute(builder: (_) => const VoyageSummaryScreen());
      case voyageSuccess:
        return MaterialPageRoute(builder: (_) => const VoyageSuccessScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Route ${settings.name} introuvable.'),
            ),
          ),
        );
    }
  }
}
