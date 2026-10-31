import '../database.dart';

class FavoriteContainsPropertyTable
    extends SupabaseTable<FavoriteContainsPropertyRow> {
  @override
  String get tableName => 'Favorite_Contains_Property';

  @override
  FavoriteContainsPropertyRow createRow(Map<String, dynamic> data) =>
      FavoriteContainsPropertyRow(data);
}

class FavoriteContainsPropertyRow extends SupabaseDataRow {
  FavoriteContainsPropertyRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => FavoriteContainsPropertyTable();

  int get favoriteID => getField<int>('FavoriteID')!;
  set favoriteID(int value) => setField<int>('FavoriteID', value);

  int get propertyID => getField<int>('PropertyID')!;
  set propertyID(int value) => setField<int>('PropertyID', value);
}
