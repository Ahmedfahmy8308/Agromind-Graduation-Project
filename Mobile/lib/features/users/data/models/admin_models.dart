/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 * 
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

class CurrentUser {
  final String userId;
  final String username;
  final String firstName;
  final String lastName;
  final String email;
  final String role;

  CurrentUser({
    required this.userId,
    required this.username,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.role,
  });

  factory CurrentUser.fromJson(Map<String, dynamic> json) {
    return CurrentUser(
      userId: json['userId']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      firstName: json['firstName']?.toString() ?? '',
      lastName: json['lastName']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      role: json['role']?.toString() ?? 'User',
    );
  }

  bool get isAdmin => role == 'Admin';
}

class AdminDashboardStats {
  final int totalRegularUsers;
  final int totalAdmins;
  final int totalUsers;

  final int agricultureTotal;
  final int cropDiseaseCount;
  final int cropRecommendationCount;
  final int cropYieldCount;
  final int fertilizerCount;
  final int fruitRipenessCount;
  final int fruitTypeCount;
  final int irrigationCount;

  final int aquacultureTotal;
  final int fishDiseaseCount;
  final int fishGrowthCount;
  final int fishTypeCount;
  final int shrimpDiseaseCount;
  final int waterQualityCount;
  final int fishStockCount;
  final int shrimpStockCount;

  final int weatherTotal;
  final int droughtCount;
  final int floodCount;
  final int rainfallCount;
  final int shortTermCount;

  final int energyTotal;
  final int energyConsumptionCount;
  final int solarForecastCount;

  final int predictionsTotal;
  final int totalImages;
  final int totalConversations;
  final int totalMessages;

  AdminDashboardStats({
    required this.totalRegularUsers,
    required this.totalAdmins,
    required this.totalUsers,
    required this.agricultureTotal,
    required this.cropDiseaseCount,
    required this.cropRecommendationCount,
    required this.cropYieldCount,
    required this.fertilizerCount,
    required this.fruitRipenessCount,
    required this.fruitTypeCount,
    required this.irrigationCount,
    required this.aquacultureTotal,
    required this.fishDiseaseCount,
    required this.fishGrowthCount,
    required this.fishTypeCount,
    required this.shrimpDiseaseCount,
    required this.waterQualityCount,
    required this.fishStockCount,
    required this.shrimpStockCount,
    required this.weatherTotal,
    required this.droughtCount,
    required this.floodCount,
    required this.rainfallCount,
    required this.shortTermCount,
    required this.energyTotal,
    required this.energyConsumptionCount,
    required this.solarForecastCount,
    required this.predictionsTotal,
    required this.totalImages,
    required this.totalConversations,
    required this.totalMessages,
  });

  factory AdminDashboardStats.fromJson(Map<String, dynamic> json) {
    final users = json['users'] as Map<String, dynamic>? ?? {};
    final predictions = json['predictions'] as Map<String, dynamic>? ?? {};
    final images = json['images'] as Map<String, dynamic>? ?? {};
    final llm = json['llm'] as Map<String, dynamic>? ?? {};

    final agri = predictions['agriculture'] as Map<String, dynamic>? ?? {};
    final agriBreak = agri['breakdown'] as Map<String, dynamic>? ?? {};

    final aqua = predictions['aquaculture'] as Map<String, dynamic>? ?? {};
    final aquaBreak = aqua['breakdown'] as Map<String, dynamic>? ?? {};

    final wthr = predictions['weather'] as Map<String, dynamic>? ?? {};
    final wthrBreak = wthr['breakdown'] as Map<String, dynamic>? ?? {};

    final energy = predictions['energy'] as Map<String, dynamic>? ?? {};
    final energyBreak = energy['breakdown'] as Map<String, dynamic>? ?? {};

    return AdminDashboardStats(
      totalRegularUsers: (users['totalRegularUsers'] as num?)?.toInt() ?? 0,
      totalAdmins: (users['totalAdmins'] as num?)?.toInt() ?? 0,
      totalUsers: (users['totalUsers'] as num?)?.toInt() ?? 0,
      agricultureTotal: (agri['total'] as num?)?.toInt() ?? 0,
      cropDiseaseCount: (agriBreak['cropDisease'] as num?)?.toInt() ?? 0,
      cropRecommendationCount: (agriBreak['cropRecommendation'] as num?)?.toInt() ?? 0,
      cropYieldCount: (agriBreak['cropYield'] as num?)?.toInt() ?? 0,
      fertilizerCount: (agriBreak['fertilizer'] as num?)?.toInt() ?? 0,
      fruitRipenessCount: (agriBreak['fruitRipeness'] as num?)?.toInt() ?? 0,
      fruitTypeCount: (agriBreak['fruitType'] as num?)?.toInt() ?? 0,
      irrigationCount: (agriBreak['irrigation'] as num?)?.toInt() ?? 0,
      aquacultureTotal: (aqua['total'] as num?)?.toInt() ?? 0,
      fishDiseaseCount: (aquaBreak['fishDisease'] as num?)?.toInt() ?? 0,
      fishGrowthCount: (aquaBreak['fishGrowth'] as num?)?.toInt() ?? 0,
      fishTypeCount: (aquaBreak['fishType'] as num?)?.toInt() ?? 0,
      shrimpDiseaseCount: (aquaBreak['shrimpDisease'] as num?)?.toInt() ?? 0,
      waterQualityCount: (aquaBreak['waterQuality'] as num?)?.toInt() ?? 0,
      fishStockCount: (aquaBreak['fishStock'] as num?)?.toInt() ?? 0,
      shrimpStockCount: (aquaBreak['shrimpStock'] as num?)?.toInt() ?? 0,
      weatherTotal: (wthr['total'] as num?)?.toInt() ?? 0,
      droughtCount: (wthrBreak['drought'] as num?)?.toInt() ?? 0,
      floodCount: (wthrBreak['flood'] as num?)?.toInt() ?? 0,
      rainfallCount: (wthrBreak['rainfall'] as num?)?.toInt() ?? 0,
      shortTermCount: (wthrBreak['shortTerm'] as num?)?.toInt() ?? 0,
      energyTotal: (energy['total'] as num?)?.toInt() ?? 0,
      energyConsumptionCount: (energyBreak['energyConsumption'] as num?)?.toInt() ?? 0,
      solarForecastCount: (energyBreak['solarForecast'] as num?)?.toInt() ?? 0,
      predictionsTotal: (predictions['total'] as num?)?.toInt() ?? 0,
      totalImages: (images['totalImages'] as num?)?.toInt() ?? 0,
      totalConversations: (llm['totalConversations'] as num?)?.toInt() ?? 0,
      totalMessages: (llm['totalMessages'] as num?)?.toInt() ?? 0,
    );
  }
}

class AdminUserSummary {
  final String id;
  final String userName;
  final String firstName;
  final String lastName;
  final String fullName;
  final String email;
  final String? phoneNumber;
  final String role;
  final bool isActive;
  final DateTime createdDate;

  AdminUserSummary({
    required this.id,
    required this.userName,
    required this.firstName,
    required this.lastName,
    required this.fullName,
    required this.email,
    this.phoneNumber,
    required this.role,
    required this.isActive,
    required this.createdDate,
  });

  factory AdminUserSummary.fromJson(Map<String, dynamic> json) {
    DateTime parseDt(dynamic v) {
      if (v == null) return DateTime.now();
      return DateTime.tryParse(v.toString()) ?? DateTime.now();
    }

    return AdminUserSummary(
      id: json['id']?.toString() ?? '',
      userName: json['userName']?.toString() ?? '',
      firstName: json['firstName']?.toString() ?? '',
      lastName: json['lastName']?.toString() ?? '',
      fullName: json['fullName']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phoneNumber: json['phoneNumber']?.toString(),
      role: json['role']?.toString() ?? 'User',
      isActive: json['isActive'] == true,
      createdDate: parseDt(json['createdDate'] ?? json['createdDate']),
    );
  }
}

class UserStatsResponse {
  final AdminUserSummary user;
  final int agricultureTotal;
  final int cropDiseaseCount;
  final int cropRecommendationCount;
  final int cropYieldCount;
  final int fertilizerCount;
  final int fruitRipenessCount;
  final int fruitTypeCount;
  final int irrigationCount;

  final int aquacultureTotal;
  final int fishDiseaseCount;
  final int fishGrowthCount;
  final int fishTypeCount;
  final int shrimpDiseaseCount;
  final int waterQualityCount;
  final int fishStockCount;
  final int shrimpStockCount;

  final int weatherTotal;
  final int droughtCount;
  final int floodCount;
  final int rainfallCount;
  final int shortTermCount;

  final int energyTotal;
  final int energyConsumptionCount;
  final int solarForecastCount;

  final int predictionsTotal;
  final int conversations;

  UserStatsResponse({
    required this.user,
    required this.agricultureTotal,
    required this.cropDiseaseCount,
    required this.cropRecommendationCount,
    required this.cropYieldCount,
    required this.fertilizerCount,
    required this.fruitRipenessCount,
    required this.fruitTypeCount,
    required this.irrigationCount,
    required this.aquacultureTotal,
    required this.fishDiseaseCount,
    required this.fishGrowthCount,
    required this.fishTypeCount,
    required this.shrimpDiseaseCount,
    required this.waterQualityCount,
    required this.fishStockCount,
    required this.shrimpStockCount,
    required this.weatherTotal,
    required this.droughtCount,
    required this.floodCount,
    required this.rainfallCount,
    required this.shortTermCount,
    required this.energyTotal,
    required this.energyConsumptionCount,
    required this.solarForecastCount,
    required this.predictionsTotal,
    required this.conversations,
  });

  factory UserStatsResponse.fromJson(Map<String, dynamic> json) {
    final predictions = json['predictions'] as Map<String, dynamic>? ?? {};

    final agri = predictions['agriculture'] as Map<String, dynamic>? ?? {};
    final aqua = predictions['aquaculture'] as Map<String, dynamic>? ?? {};
    final wthr = predictions['weather'] as Map<String, dynamic>? ?? {};
    final energy = predictions['energy'] as Map<String, dynamic>? ?? {};

    return UserStatsResponse(
      user: AdminUserSummary.fromJson(json['user'] as Map<String, dynamic>? ?? {}),
      agricultureTotal: (agri['total'] as num?)?.toInt() ?? 0,
      cropDiseaseCount: (agri['cropDisease'] as num?)?.toInt() ?? 0,
      cropRecommendationCount: (agri['cropRecommendation'] as num?)?.toInt() ?? 0,
      cropYieldCount: (agri['cropYield'] as num?)?.toInt() ?? 0,
      fertilizerCount: (agri['fertilizer'] as num?)?.toInt() ?? 0,
      fruitRipenessCount: (agri['fruitRipeness'] as num?)?.toInt() ?? 0,
      fruitTypeCount: (agri['fruitType'] as num?)?.toInt() ?? 0,
      irrigationCount: (agri['irrigation'] as num?)?.toInt() ?? 0,
      aquacultureTotal: (aqua['total'] as num?)?.toInt() ?? 0,
      fishDiseaseCount: (aqua['fishDisease'] as num?)?.toInt() ?? 0,
      fishGrowthCount: (aqua['fishGrowth'] as num?)?.toInt() ?? 0,
      fishTypeCount: (aqua['fishType'] as num?)?.toInt() ?? 0,
      shrimpDiseaseCount: (aqua['shrimpDisease'] as num?)?.toInt() ?? 0,
      waterQualityCount: (aqua['waterQuality'] as num?)?.toInt() ?? 0,
      fishStockCount: (aqua['fishStock'] as num?)?.toInt() ?? 0,
      shrimpStockCount: (aqua['shrimpStock'] as num?)?.toInt() ?? 0,
      weatherTotal: (wthr['total'] as num?)?.toInt() ?? 0,
      droughtCount: (wthr['drought'] as num?)?.toInt() ?? 0,
      floodCount: (wthr['flood'] as num?)?.toInt() ?? 0,
      rainfallCount: (wthr['rainfall'] as num?)?.toInt() ?? 0,
      shortTermCount: (wthr['shortTerm'] as num?)?.toInt() ?? 0,
      energyTotal: (energy['total'] as num?)?.toInt() ?? 0,
      energyConsumptionCount: (energy['energyConsumption'] as num?)?.toInt() ?? 0,
      solarForecastCount: (energy['solarForecast'] as num?)?.toInt() ?? 0,
      predictionsTotal: (predictions['total'] as num?)?.toInt() ?? 0,
      conversations: (json['conversations'] as num?)?.toInt() ?? 0,
    );
  }
}

class PagedUsersResult {
  final List<AdminUserSummary> items;
  final int pageNumber;
  final int pageSize;
  final int totalCount;
  final int totalPages;

  PagedUsersResult({
    required this.items,
    required this.pageNumber,
    required this.pageSize,
    required this.totalCount,
    required this.totalPages,
  });

  factory PagedUsersResult.fromJson(Map<String, dynamic> json) {
    final list = json['items'] as List? ?? [];
    return PagedUsersResult(
      items: list.map((e) => AdminUserSummary.fromJson(e as Map<String, dynamic>)).toList(),
      pageNumber: (json['pageNumber'] as num?)?.toInt() ?? 1,
      pageSize: (json['pageSize'] as num?)?.toInt() ?? 10,
      totalCount: (json['totalCount'] as num?)?.toInt() ?? 0,
      totalPages: (json['totalPages'] as num?)?.toInt() ?? 0,
    );
  }
}

