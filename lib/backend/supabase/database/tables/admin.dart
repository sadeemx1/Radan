import '../database.dart';

class AdminTable extends SupabaseTable<AdminRow> {
  @override
  String get tableName => 'Admin';

  @override
  AdminRow createRow(Map<String, dynamic> data) => AdminRow(data);
}

class AdminRow extends SupabaseDataRow {
  AdminRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => AdminTable();

  String get name => getField<String>('Name')!;
  set name(String value) => setField<String>('Name', value);

  String get email => getField<String>('Email')!;
  set email(String value) => setField<String>('Email', value);

  String get adminID => getField<String>('AdminID')!;
  set adminID(String value) => setField<String>('AdminID', value);
}
