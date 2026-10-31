

String reasonsForId(
  List<int> ids,
  List<String> reasons,
  int id,
) {
  final i = ids.indexOf(id);
  return (i >= 0 && i < reasons.length) ? reasons[i] : '';
}
