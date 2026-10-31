import '../database.dart';

class InvestorTable extends SupabaseTable<InvestorRow> {
  @override
  String get tableName => 'Investor';

  @override
  InvestorRow createRow(Map<String, dynamic> data) => InvestorRow(data);
}

class InvestorRow extends SupabaseDataRow {
  InvestorRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => InvestorTable();

  String? get investorID => getField<String>('InvestorID');
  set investorID(String? value) => setField<String>('InvestorID', value);

  String get name => getField<String>('Name')!;
  set name(String value) => setField<String>('Name', value);

  String get email => getField<String>('Email')!;
  set email(String value) => setField<String>('Email', value);
}
