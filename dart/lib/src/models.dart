/// Response models for the Username Profanity API.

/// API Response wrapper.
class UsernameprofanityResponse {
  final String status;
  final dynamic error;
  final UsernameprofanityData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UsernameprofanityResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UsernameprofanityResponse.fromJson(Map<String, dynamic> json) => UsernameprofanityResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UsernameprofanityData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Username Profanity API.

class UsernameprofanityData {
  String? username;
  bool? isProfane;
  List<String>? matchedWords;
  List<String>? categories;
  bool? isReserved;
  dynamic reservedTerm;
  List<dynamic>? contactInfo;
  String? censored;
  bool? isAllowed;

  UsernameprofanityData({
    this.username,
    this.isProfane,
    this.matchedWords,
    this.categories,
    this.isReserved,
    this.reservedTerm,
    this.contactInfo,
    this.censored,
    this.isAllowed,
  });

  factory UsernameprofanityData.fromJson(Map<String, dynamic> json) => UsernameprofanityData(
      username: json['username'],
      isProfane: json['isProfane'],
      matchedWords: (json['matchedWords'] as List?)?.cast<String>(),
      categories: (json['categories'] as List?)?.cast<String>(),
      isReserved: json['isReserved'],
      reservedTerm: json['reservedTerm'],
      contactInfo: (json['contactInfo'] as List?)?.cast<dynamic>(),
      censored: json['censored'],
      isAllowed: json['isAllowed'],
    );
}

class UsernameprofanityRequest {
  String username;

  UsernameprofanityRequest({
    required this.username,
  });

  Map<String, dynamic> toJson() => {
      'username': username,
    };
}
