import '../database.dart';

class DistinctCitiesViewTable extends SupabaseTable<DistinctCitiesViewRow> {
  @override
  String get tableName => 'distinct_cities_view';

  @override
  DistinctCitiesViewRow createRow(Map<String, dynamic> data) =>
      DistinctCitiesViewRow(data);
}

class DistinctCitiesViewRow extends SupabaseDataRow {
  DistinctCitiesViewRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => DistinctCitiesViewTable();

  String? get city => getField<String>('city');
  set city(String? value) => setField<String>('city', value);
}
