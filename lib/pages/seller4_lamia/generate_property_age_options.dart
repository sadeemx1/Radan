

List<String> generatePropertyAgeOptions() {
  List<String> options = [];

  options.add('جديد');
  options.add('سنة');
  options.add('سنتان');

  for (int age = 3; age <= 50; age++) {
    options.add('$age سنوات');
  }
  return options;
}
