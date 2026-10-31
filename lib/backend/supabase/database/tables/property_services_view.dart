import '../database.dart';

class PropertyServicesViewTable extends SupabaseTable<PropertyServicesViewRow> {
  @override
  String get tableName => 'property_services_view';

  @override
  PropertyServicesViewRow createRow(Map<String, dynamic> data) =>
      PropertyServicesViewRow(data);
}

class PropertyServicesViewRow extends SupabaseDataRow {
  PropertyServicesViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PropertyServicesViewTable();

  int? get propertyID => getField<int>('PropertyID');
  set propertyID(int? value) => setField<int>('PropertyID', value);

  double? get distance => getField<double>('Distance');
  set distance(double? value) => setField<double>('Distance', value);

  String? get name => getField<String>('Name');
  set name(String? value) => setField<String>('Name', value);

  String? get type => getField<String>('Type');
  set type(String? value) => setField<String>('Type', value);
}
