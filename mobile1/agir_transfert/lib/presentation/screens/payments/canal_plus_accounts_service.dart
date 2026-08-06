class CanalPlusAccountsService {
  static final CanalPlusAccountsService _instance = CanalPlusAccountsService._internal();
  
  factory CanalPlusAccountsService() {
    return _instance;
  }
  
  CanalPlusAccountsService._internal();

  final List<Map<String, String>> savedAccounts = [
    {'libelle': 'Maison', 'number': '23800171672228'},
    {'libelle': 'Parents', 'number': '24110012721824'},
  ];
}
