import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import 'backend/supabase/supabase.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _userFavoriteIds =
          prefs.getStringList('ff_userFavoriteIds')?.map(int.parse).toList() ??
              _userFavoriteIds;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  String _appSelectedType = '';
  String get appSelectedType => _appSelectedType;
  set appSelectedType(String value) {
    _appSelectedType = value;
  }

  String _appSelectedAge = '';
  String get appSelectedAge => _appSelectedAge;
  set appSelectedAge(String value) {
    _appSelectedAge = value;
  }

  String _appSelectedCity = '';
  String get appSelectedCity => _appSelectedCity;
  set appSelectedCity(String value) {
    _appSelectedCity = value;
  }

  String _appSelectedDistrict = '';
  String get appSelectedDistrict => _appSelectedDistrict;
  set appSelectedDistrict(String value) {
    _appSelectedDistrict = value;
  }

  String _appSelectedPriority = '';
  String get appSelectedPriority => _appSelectedPriority;
  set appSelectedPriority(String value) {
    _appSelectedPriority = value;
  }

  String _appSelectedBudget = '';
  String get appSelectedBudget => _appSelectedBudget;
  set appSelectedBudget(String value) {
    _appSelectedBudget = value;
  }

  List<int> _recommendedPropertyIds = [];
  List<int> get recommendedPropertyIds => _recommendedPropertyIds;
  set recommendedPropertyIds(List<int> value) {
    _recommendedPropertyIds = value;
  }

  void addToRecommendedPropertyIds(int value) {
    recommendedPropertyIds.add(value);
  }

  void removeFromRecommendedPropertyIds(int value) {
    recommendedPropertyIds.remove(value);
  }

  void removeAtIndexFromRecommendedPropertyIds(int index) {
    recommendedPropertyIds.removeAt(index);
  }

  void updateRecommendedPropertyIdsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    recommendedPropertyIds[index] = updateFn(_recommendedPropertyIds[index]);
  }

  void insertAtIndexInRecommendedPropertyIds(int index, int value) {
    recommendedPropertyIds.insert(index, value);
  }

  int _filterMaxPrice = 99999999;
  int get filterMaxPrice => _filterMaxPrice;
  set filterMaxPrice(int value) {
    _filterMaxPrice = value;
  }

  double _filterMinRoi = 0.0;
  double get filterMinRoi => _filterMinRoi;
  set filterMinRoi(double value) {
    _filterMinRoi = value;
  }

  double _filterMaxRoi = 1000.0;
  double get filterMaxRoi => _filterMaxRoi;
  set filterMaxRoi(double value) {
    _filterMaxRoi = value;
  }

  String _filterSortBy = '';
  String get filterSortBy => _filterSortBy;
  set filterSortBy(String value) {
    _filterSortBy = value;
  }

  String _filterCity = '%';
  String get filterCity => _filterCity;
  set filterCity(String value) {
    _filterCity = value;
  }

  String _filterDistrict = '%';
  String get filterDistrict => _filterDistrict;
  set filterDistrict(String value) {
    _filterDistrict = value;
  }

  int _filterMinPrice = 0;
  int get filterMinPrice => _filterMinPrice;
  set filterMinPrice(int value) {
    _filterMinPrice = value;
  }

  String _propertyTitle = '';
  String get propertyTitle => _propertyTitle;
  set propertyTitle(String value) {
    _propertyTitle = value;
  }

  String _propertyType = '';
  String get propertyType => _propertyType;
  set propertyType(String value) {
    _propertyType = value;
  }

  String _propertyDescription = '';
  String get propertyDescription => _propertyDescription;
  set propertyDescription(String value) {
    _propertyDescription = value;
  }

  double _purchasePrice = 0.0;
  double get purchasePrice => _purchasePrice;
  set purchasePrice(double value) {
    _purchasePrice = value;
  }

  double _monthlyRent = 0.0;
  double get monthlyRent => _monthlyRent;
  set monthlyRent(double value) {
    _monthlyRent = value;
  }

  double _renovationCost = 0.0;
  double get renovationCost => _renovationCost;
  set renovationCost(double value) {
    _renovationCost = value;
  }

  double _annualOperatingCost = 0.0;
  double get annualOperatingCost => _annualOperatingCost;
  set annualOperatingCost(double value) {
    _annualOperatingCost = value;
  }

  LatLng? _propertyLocation = LatLng(24.7135517, 46.6752957);
  LatLng? get propertyLocation => _propertyLocation;
  set propertyLocation(LatLng? value) {
    _propertyLocation = value;
  }

  double _propertyLatitude = 0.0;
  double get propertyLatitude => _propertyLatitude;
  set propertyLatitude(double value) {
    _propertyLatitude = value;
  }

  double _propertyLongitude = 0.0;
  double get propertyLongitude => _propertyLongitude;
  set propertyLongitude(double value) {
    _propertyLongitude = value;
  }

  List<int> _userFavoriteIds = [];
  List<int> get userFavoriteIds => _userFavoriteIds;
  set userFavoriteIds(List<int> value) {
    _userFavoriteIds = value;
    prefs.setStringList(
        'ff_userFavoriteIds', value.map((x) => x.toString()).toList());
  }

  void addToUserFavoriteIds(int value) {
    userFavoriteIds.add(value);
    prefs.setStringList('ff_userFavoriteIds',
        _userFavoriteIds.map((x) => x.toString()).toList());
  }

  void removeFromUserFavoriteIds(int value) {
    userFavoriteIds.remove(value);
    prefs.setStringList('ff_userFavoriteIds',
        _userFavoriteIds.map((x) => x.toString()).toList());
  }

  void removeAtIndexFromUserFavoriteIds(int index) {
    userFavoriteIds.removeAt(index);
    prefs.setStringList('ff_userFavoriteIds',
        _userFavoriteIds.map((x) => x.toString()).toList());
  }

  void updateUserFavoriteIdsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    userFavoriteIds[index] = updateFn(_userFavoriteIds[index]);
    prefs.setStringList('ff_userFavoriteIds',
        _userFavoriteIds.map((x) => x.toString()).toList());
  }

  void insertAtIndexInUserFavoriteIds(int index, int value) {
    userFavoriteIds.insert(index, value);
    prefs.setStringList('ff_userFavoriteIds',
        _userFavoriteIds.map((x) => x.toString()).toList());
  }

  List<int> _selectedForCompare = [];
  List<int> get selectedForCompare => _selectedForCompare;
  set selectedForCompare(List<int> value) {
    _selectedForCompare = value;
  }

  void addToSelectedForCompare(int value) {
    selectedForCompare.add(value);
  }

  void removeFromSelectedForCompare(int value) {
    selectedForCompare.remove(value);
  }

  void removeAtIndexFromSelectedForCompare(int index) {
    selectedForCompare.removeAt(index);
  }

  void updateSelectedForCompareAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    selectedForCompare[index] = updateFn(_selectedForCompare[index]);
  }

  void insertAtIndexInSelectedForCompare(int index, int value) {
    selectedForCompare.insert(index, value);
  }

  String _propertyAge = '';
  String get propertyAge => _propertyAge;
  set propertyAge(String value) {
    _propertyAge = value;
  }

  double _propertyArea = 0.0;
  double get propertyArea => _propertyArea;
  set propertyArea(double value) {
    _propertyArea = value;
  }

  int _roomsCount = 0;
  int get roomsCount => _roomsCount;
  set roomsCount(int value) {
    _roomsCount = value;
  }

  int _bathroomsCount = 0;
  int get bathroomsCount => _bathroomsCount;
  set bathroomsCount(int value) {
    _bathroomsCount = value;
  }

  int _livingroomsCount = 0;
  int get livingroomsCount => _livingroomsCount;
  set livingroomsCount(int value) {
    _livingroomsCount = value;
  }

  List<String> _propertyImage = [];
  List<String> get propertyImage => _propertyImage;
  set propertyImage(List<String> value) {
    _propertyImage = value;
  }

  void addToPropertyImage(String value) {
    propertyImage.add(value);
  }

  void removeFromPropertyImage(String value) {
    propertyImage.remove(value);
  }

  void removeAtIndexFromPropertyImage(int index) {
    propertyImage.removeAt(index);
  }

  void updatePropertyImageAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    propertyImage[index] = updateFn(_propertyImage[index]);
  }

  void insertAtIndexInPropertyImage(int index, String value) {
    propertyImage.insert(index, value);
  }

  String _city = '';
  String get city => _city;
  set city(String value) {
    _city = value;
  }

  String _district = '';
  String get district => _district;
  set district(String value) {
    _district = value;
  }

  String _selectedSort = '';
  String get selectedSort => _selectedSort;
  set selectedSort(String value) {
    _selectedSort = value;
  }

  bool _isFavorite = false;
  bool get isFavorite => _isFavorite;
  set isFavorite(bool value) {
    _isFavorite = value;
  }

  int _currentFavoriteId = 0;
  int get currentFavoriteId => _currentFavoriteId;
  set currentFavoriteId(int value) {
    _currentFavoriteId = value;
  }

  List<String> _recommendedReasons = [];
  List<String> get recommendedReasons => _recommendedReasons;
  set recommendedReasons(List<String> value) {
    _recommendedReasons = value;
  }

  void addToRecommendedReasons(String value) {
    recommendedReasons.add(value);
  }

  void removeFromRecommendedReasons(String value) {
    recommendedReasons.remove(value);
  }

  void removeAtIndexFromRecommendedReasons(int index) {
    recommendedReasons.removeAt(index);
  }

  void updateRecommendedReasonsAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    recommendedReasons[index] = updateFn(_recommendedReasons[index]);
  }

  void insertAtIndexInRecommendedReasons(int index, String value) {
    recommendedReasons.insert(index, value);
  }

  int _mapFilterMinPrice = 0;
  int get mapFilterMinPrice => _mapFilterMinPrice;
  set mapFilterMinPrice(int value) {
    _mapFilterMinPrice = value;
  }

  int _mapFilterMaxPrice = 99999999;
  int get mapFilterMaxPrice => _mapFilterMaxPrice;
  set mapFilterMaxPrice(int value) {
    _mapFilterMaxPrice = value;
  }

  double _mapFilterMinRoi = 0.0;
  double get mapFilterMinRoi => _mapFilterMinRoi;
  set mapFilterMinRoi(double value) {
    _mapFilterMinRoi = value;
  }

  double _mapFilterMaxRoi = 99999999.0;
  double get mapFilterMaxRoi => _mapFilterMaxRoi;
  set mapFilterMaxRoi(double value) {
    _mapFilterMaxRoi = value;
  }

  String _mapFilterCity = '%';
  String get mapFilterCity => _mapFilterCity;
  set mapFilterCity(String value) {
    _mapFilterCity = value;
  }

  ///
  ///
  ///
  String _mapFilterDistrict = '%';
  String get mapFilterDistrict => _mapFilterDistrict;
  set mapFilterDistrict(String value) {
    _mapFilterDistrict = value;
  }

  bool _isMapFilterOpen = false;
  bool get isMapFilterOpen => _isMapFilterOpen;
  set isMapFilterOpen(bool value) {
    _isMapFilterOpen = value;
  }

  List<String> _chatMessages = [
    'اهلًا  أنا مساعدك العقاري 🤖 كيف أقدر أساعدك اليوم؟'
  ];
  List<String> get chatMessages => _chatMessages;
  set chatMessages(List<String> value) {
    _chatMessages = value;
  }

  void addToChatMessages(String value) {
    chatMessages.add(value);
  }

  void removeFromChatMessages(String value) {
    chatMessages.remove(value);
  }

  void removeAtIndexFromChatMessages(int index) {
    chatMessages.removeAt(index);
  }

  void updateChatMessagesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    chatMessages[index] = updateFn(_chatMessages[index]);
  }

  void insertAtIndexInChatMessages(int index, String value) {
    chatMessages.insert(index, value);
  }

  List<bool> _isBotList = [false];
  List<bool> get isBotList => _isBotList;
  set isBotList(List<bool> value) {
    _isBotList = value;
  }

  void addToIsBotList(bool value) {
    isBotList.add(value);
  }

  void removeFromIsBotList(bool value) {
    isBotList.remove(value);
  }

  void removeAtIndexFromIsBotList(int index) {
    isBotList.removeAt(index);
  }

  void updateIsBotListAtIndex(
    int index,
    bool Function(bool) updateFn,
  ) {
    isBotList[index] = updateFn(_isBotList[index]);
  }

  void insertAtIndexInIsBotList(int index, bool value) {
    isBotList.insert(index, value);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
