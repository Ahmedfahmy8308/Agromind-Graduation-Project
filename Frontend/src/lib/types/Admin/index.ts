/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */

export interface AdminDashboardStats {
  users: {
    totalRegularUsers: number;
    totalAdmins: number;
    totalUsers: number;
  };
  predictions: {
    agriculture: {
      total: number;
      breakdown: {
        cropDisease: number;
        cropRecommendation: number;
        cropYield: number;
        fertilizer: number;
        fruitRipeness: number;
        fruitType: number;
        irrigation: number;
      };
    };
    aquaculture: {
      total: number;
      breakdown: {
        fishDisease: number;
        fishGrowth: number;
        fishType: number;
        shrimpDisease: number;
        waterQuality: number;
        fishStock: number;
        shrimpStock: number;
      };
    };
    weather: {
      total: number;
      breakdown: {
        drought: number;
        flood: number;
        rainfall: number;
        shortTerm: number;
      };
    };
    energy: {
      total: number;
      breakdown: {
        energyConsumption: number;
        solarForecast: number;
      };
    };
    total: number;
  };
  images: {
    totalImages: number;
  };
  llm: {
    totalConversations: number;
    totalMessages: number;
  };
}

export interface AdminUserSummary {
  id: string;
  userName: string;
  firstName: string;
  lastName: string;
  fullName: string;
  email: string;
  phoneNumber?: string;
  role: string;
  isActive: boolean;
  createdDate: string;
}

export interface UserStatsResponse {
  user: AdminUserSummary;
  predictions: {
    agriculture: {
      total: number;
      cropDisease: number;
      cropRecommendation: number;
      cropYield: number;
      fertilizer: number;
      fruitRipeness: number;
      fruitType: number;
      irrigation: number;
    };
    aquaculture: {
      total: number;
      fishDisease: number;
      fishGrowth: number;
      fishType: number;
      shrimpDisease: number;
      waterQuality: number;
      fishStock: number;
      shrimpStock: number;
    };
    weather: {
      total: number;
      drought: number;
      flood: number;
      rainfall: number;
      shortTerm: number;
    };
    energy: {
      total: number;
      energyConsumption: number;
      solarForecast: number;
    };
    total: number;
  };
  conversations: number;
}

export interface AdminApiResponse<T> {
  success: boolean;
  data: T;
  message: string;
}
