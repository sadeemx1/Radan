import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class AskGeminiCall {
  static Future<ApiCallResponse> call({
    String? prompt = '',
    List<String>? chatMessagesList,
    List<bool>? isBotListList,
  }) async {
    final chatMessages = _serializeList(chatMessagesList);
    final isBotList = _serializeList(isBotListList);

    final ffApiRequestBody = '''
{
  "prompt": ${prompt == null ? 'null' : '"${escapeStringForJson(prompt)}"'},
  "chatMessages": ${chatMessages},
  "isBotList": ${isBotList}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'AskGemini',
      apiUrl:
          'https://dmhhosxwjydnzjsdlgaz.supabase.co/functions/v1/gemini-chatbot',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization':
            'Bearer sb_publishable_5RgjkDkRoP-EwNOQ0B67XA_DGzmxWZQ',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GeminiRecommendCallCall {
  static Future<ApiCallResponse> call({
    String? userPreferences = '',
    String? availableProperties = '',
  }) async {
    final ffApiRequestBody = '''
{
  "userPreferences": ${userPreferences == null ? 'null' : '"${escapeStringForJson(userPreferences)}"'},
  "availableProperties": ${availableProperties == null ? 'null' : '"${escapeStringForJson(availableProperties)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GeminiRecommendCall',
      apiUrl:
          'https://dmhhosxwjydnzjsdlgaz.supabase.co/functions/v1/gemini-recommend',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization':
            'Bearer sb_publishable_5RgjkDkRoP-EwNOQ0B67XA_DGzmxWZQ',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? recommendedIds(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.candidates[0].content.parts[0].text''',
      ));
}

class GeminiComparePropertiesCall {
  static Future<ApiCallResponse> call({
    String? propertyOneDetails = '',
    String? propertyTwoDetails = '',
    String? servicesOneResult = '',
    String? servicesTwoResult = '',
  }) async {
    final ffApiRequestBody = '''
{
  "propertyOneDetails": ${propertyOneDetails == null ? 'null' : '"${escapeStringForJson(propertyOneDetails)}"'},
  "servicesOneResult": ${servicesOneResult == null ? 'null' : '"${escapeStringForJson(servicesOneResult)}"'},
  "propertyTwoDetails": ${propertyTwoDetails == null ? 'null' : '"${escapeStringForJson(propertyTwoDetails)}"'},
  "servicesTwoResult": ${servicesTwoResult == null ? 'null' : '"${escapeStringForJson(servicesTwoResult)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'GeminiCompareProperties',
      apiUrl:
          'https://dmhhosxwjydnzjsdlgaz.supabase.co/functions/v1/gemini-compare',
      callType: ApiCallType.POST,
      headers: {
        'Authorization':
            'Bearer  sb_publishable_5RgjkDkRoP-EwNOQ0B67XA_DGzmxWZQ',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? aiResultText(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.candidates[0].content.parts[0].text''',
      ));
}

class DeleteRejectedSellerCall {
  static Future<ApiCallResponse> call({
    String? jwtToken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'DeleteRejectedSeller',
      apiUrl:
          'https://dmhhosxwjydnzjsdlgaz.supabase.co/functions/v1/delete-rejected-seller',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${jwtToken}',
      },
      params: {},
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ReverseGeocodeCall {
  static Future<ApiCallResponse> call({
    String? latlng = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'ReverseGeocode',
      apiUrl: 'https://maps.googleapis.com/maps/api/geocode/json',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'latlng': latlng,
        'language': "ar",
        'key': "AIzaSyBq4f6pb1KAFtuUxWGwPAiwJ0mgosVaB6s",
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class UpdateEmailCall {
  static Future<ApiCallResponse> call({
    String? jwtToken = '',
    String? newEmail = '',
  }) async {
    final ffApiRequestBody = '''
{
  "newEmail": ${newEmail == null ? 'null' : '"${escapeStringForJson(newEmail)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'UpdateEmail',
      apiUrl:
          'https://dmhhosxwjydnzjsdlgaz.supabase.co/functions/v1/update-email',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${jwtToken}',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CheckEmailExistsCall {
  static Future<ApiCallResponse> call({
    String? email = '',
  }) async {
    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'CheckEmailExists',
      apiUrl:
          'https://dmhhosxwjydnzjsdlgaz.supabase.co/functions/v1/check-email-exists',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}
