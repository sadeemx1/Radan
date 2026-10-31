import '../database.dart';

class SellerTable extends SupabaseTable<SellerRow> {
  @override
  String get tableName => 'Seller';

  @override
  SellerRow createRow(Map<String, dynamic> data) => SellerRow(data);
}

class SellerRow extends SupabaseDataRow {
  SellerRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SellerTable();

  String? get sellerID => getField<String>('SellerID');
  set sellerID(String? value) => setField<String>('SellerID', value);

  String get name => getField<String>('Name')!;
  set name(String value) => setField<String>('Name', value);

  int? get phoneNum => getField<int>('PhoneNum');
  set phoneNum(int? value) => setField<int>('PhoneNum', value);

  String get email => getField<String>('Email')!;
  set email(String value) => setField<String>('Email', value);

  String? get bio => getField<String>('Bio');
  set bio(String? value) => setField<String>('Bio', value);

  String? get accountStatus => getField<String>('AccountStatus');
  set accountStatus(String? value) => setField<String>('AccountStatus', value);

  String get falLicense => getField<String>('FalLicense')!;
  set falLicense(String value) => setField<String>('FalLicense', value);

  String? get adminID => getField<String>('AdminID');
  set adminID(String? value) => setField<String>('AdminID', value);

  DateTime? get createdAt => getField<DateTime>('CreatedAt');
  set createdAt(DateTime? value) => setField<DateTime>('CreatedAt', value);

  String? get falLicName => getField<String>('FalLicName');
  set falLicName(String? value) => setField<String>('FalLicName', value);

  String? get profileImage => getField<String>('ProfileImage');
  set profileImage(String? value) => setField<String>('ProfileImage', value);

  int? get whatsappNum => getField<int>('WhatsappNum');
  set whatsappNum(int? value) => setField<int>('WhatsappNum', value);

  bool? get viewed => getField<bool>('Viewed');
  set viewed(bool? value) => setField<bool>('Viewed', value);
}
