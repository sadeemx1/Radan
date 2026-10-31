
import '/backend/supabase/supabase.dart';

String convertPropertiesToText(
  List<PropertyRow> propertiesList,
  List<PropertyServicesViewRow> servicesList,
) {
  if (propertiesList.isEmpty) {
    return 'لا توجد عقارات متاحة حالياً.';
  }

  final currentYear = DateTime.now().year;

  return propertiesList.map((p) {
    final age = currentYear - p.yearBuilt;
    final propertyAge = age < 0 ? 0 : age;

    // Get nearby services belonging to this property.
    final propertyServices =
        servicesList.where((s) => s.propertyID == p.propertyID).toList();

    final servicesText = propertyServices.isEmpty
        ? 'لا توجد بيانات خدمات مجاورة.'
        : propertyServices.map((s) {
            return '    - ${s.name} | ${s.type} | ${s.distance} كم';
          }).join('\n');

    return '''
- (ID: ${p.propertyID}) العقار رقم
  - الاسم: ${p.propertyName}
  - النوع: ${p.type}
  - السعر: ${p.price} ريال
  - الإيجار الشهري المتوقع: ${p.monthlyRent} ريال
  - سنة البناء: ${p.yearBuilt}
  - عمر العقار بالسنوات: $propertyAge
  - الموقع: ${p.address}
  - المساحة: ${p.area} متر مربع
  - العائد على الاستثمار (ROI): ${p.roi}%
  - الخدمات المجاورة: $servicesText
---''';
  }).join('\n');
}
