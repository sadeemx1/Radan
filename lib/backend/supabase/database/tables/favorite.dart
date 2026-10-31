import '../database.dart';

class FavoriteTable extends SupabaseTable<FavoriteRow> {
  @override
  String get tableName => 'Favorite';

  @override
  FavoriteRow createRow(Map<String, dynamic> data) => FavoriteRow(data);
}

class FavoriteRow extends SupabaseDataRow {
  FavoriteRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => FavoriteTable();

  int get favoriteID => getField<int>('FavoriteID')!;
  set favoriteID(int value) => setField<int>('FavoriteID', value);

  String? get investorID => getField<String>('InvestorID');
  set investorID(String? value) => setField<String>('InvestorID', value);
}
