import '../database.dart';

class NearbyServicesTable extends SupabaseTable<NearbyServicesRow> {
  @override
  String get tableName => 'NearbyServices';

  @override
  NearbyServicesRow createRow(Map<String, dynamic> data) =>
      NearbyServicesRow(data);
}

class NearbyServicesRow extends SupabaseDataRow {
  NearbyServicesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => NearbyServicesTable();

  int get serviceID => getField<int>('ServiceID')!;
  set serviceID(int value) => setField<int>('ServiceID', value);

  String get type => getField<String>('Type')!;
  set type(String value) => setField<String>('Type', value);

  String get location => getField<String>('Location')!;
  set location(String value) => setField<String>('Location', value);

  String get name => getField<String>('Name')!;
  set name(String value) => setField<String>('Name', value);
}
