
import '/backend/supabase/supabase.dart';

String formatPropertyDetails(PropertyRow property) {
  return '''
اسم العقار: ${property.propertyName}
السعر: ${property.price} ريال
العائد على الاستثمار: ${property.roi}%
المساحة: ${property.area} متر مربع
نوع العقار: ${property.type}
الإيجار الشهري: ${property.monthlyRent} ريال
المصاريف التشغيلية: ${property.opEx} ريال
تكلفة التأهيل: ${property.rehabCost} ريال
الحي والمدينة: ${property.address}
الموقع: ${property.propertyLocation}
''';
}
