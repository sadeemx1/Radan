import '../database.dart';

class PropertyTable extends SupabaseTable<PropertyRow> {
  @override
  String get tableName => 'Property';

  @override
  PropertyRow createRow(Map<String, dynamic> data) => PropertyRow(data);
}

class PropertyRow extends SupabaseDataRow {
  PropertyRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PropertyTable();

  int get propertyID => getField<int>('PropertyID')!;
  set propertyID(int value) => setField<int>('PropertyID', value);

  String get sellerID => getField<String>('SellerID')!;
  set sellerID(String value) => setField<String>('SellerID', value);

  String get propertyName => getField<String>('PropertyName')!;
  set propertyName(String value) => setField<String>('PropertyName', value);

  double get price => getField<double>('Price')!;
  set price(double value) => setField<double>('Price', value);

  double? get monthlyRent => getField<double>('monthlyRent');
  set monthlyRent(double? value) => setField<double>('monthlyRent', value);

  String? get description => getField<String>('Description');
  set description(String? value) => setField<String>('Description', value);

  int get yearBuilt => getField<int>('yearBuilt')!;
  set yearBuilt(int value) => setField<int>('yearBuilt', value);

  String get type => getField<String>('Type')!;
  set type(String value) => setField<String>('Type', value);

  double get area => getField<double>('Area')!;
  set area(double value) => setField<double>('Area', value);

  dynamic get propertyLocation => getField<dynamic>('PropertyLocation')!;
  set propertyLocation(dynamic value) =>
      setField<dynamic>('PropertyLocation', value);

  int? get numOfLivingrooms => getField<int>('numOfLivingrooms');
  set numOfLivingrooms(int? value) => setField<int>('numOfLivingrooms', value);

  int? get numOfBathrooms => getField<int>('numOfBathrooms');
  set numOfBathrooms(int? value) => setField<int>('numOfBathrooms', value);

  int? get numOfRooms => getField<int>('numOfRooms');
  set numOfRooms(int? value) => setField<int>('numOfRooms', value);

  String get status => getField<String>('Status')!;
  set status(String value) => setField<String>('Status', value);

  double? get opEx => getField<double>('OpEx');
  set opEx(double? value) => setField<double>('OpEx', value);

  double? get rehabCost => getField<double>('rehabCost');
  set rehabCost(double? value) => setField<double>('rehabCost', value);

  String? get address => getField<String>('address');
  set address(String? value) => setField<String>('address', value);

  double? get roi => getField<double>('ROI');
  set roi(double? value) => setField<double>('ROI', value);
}
