import '../database.dart';

class PropertyImagesTable extends SupabaseTable<PropertyImagesRow> {
  @override
  String get tableName => 'Property_Images';

  @override
  PropertyImagesRow createRow(Map<String, dynamic> data) =>
      PropertyImagesRow(data);
}

class PropertyImagesRow extends SupabaseDataRow {
  PropertyImagesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => PropertyImagesTable();

  String get imageID => getField<String>('ImageID')!;
  set imageID(String value) => setField<String>('ImageID', value);

  int get propertyID => getField<int>('PropertyID')!;
  set propertyID(int value) => setField<int>('PropertyID', value);
}
