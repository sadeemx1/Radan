import '../database.dart';

class PropertyLocationsViewTable
    extends SupabaseTable<PropertyLocationsViewRow> {
  @override
  String get tableName => 'property_locations_view';

  @override
  PropertyLocationsViewRow createRow(Map<String, dynamic> data) =>
      PropertyLocationsViewRow(data);
}

class PropertyLocationsViewRow extends SupabaseDataRow {
  PropertyLocationsViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PropertyLocationsViewTable();

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);

  String? get district => getField<String>('district');
  set district(String? value) => setField<String>('district', value);
}
