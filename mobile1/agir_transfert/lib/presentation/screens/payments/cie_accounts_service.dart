class CieAccountsService {
  static final CieAccountsService _instance = CieAccountsService._internal();
  factory CieAccountsService() => _instance;
  CieAccountsService._internal();
  
  // Simulated storage
  List<Map<String, String>> savedAccounts = [];
}
