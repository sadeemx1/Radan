import '../database.dart';

class PropertyHasServiceTable extends SupabaseTable<PropertyHasServiceRow> {
  @override
  String get tableName => 'Property_Has_Service';

  @override
  PropertyHasServiceRow createRow(Map<String, dynamic> data) =>
      PropertyHasServiceRow(data);
}

class PropertyHasServiceRow extends SupabaseDataRow {
  PropertyHasServiceRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PropertyHasServiceTable();

  int get propertyID => getField<int>('PropertyID')!;
  set propertyID(int value) => setField<int>('PropertyID', value);

  int get serviceID => getField<int>('ServiceID')!;
  set serviceID(int value) => setField<int>('ServiceID', value);

  double get distance => getField<double>('Distance')!;
  set distance(double value) => setField<double>('Distance', value);
}
