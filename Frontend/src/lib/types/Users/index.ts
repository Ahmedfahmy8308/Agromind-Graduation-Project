/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Users Module — Types ───────────────────────────────────────────────────────

// ── Shared ────────────────────────────────────────────────────────────────────

export interface PagedResult<T> {
  items: T[];
  totalCount: number;
  pageNumber: number;
  pageSize: number;
}

// ── Farmer (Regular User) ─────────────────────────────────────────────────────

export interface RegularUserProfile {
  id: number;
  userId: string;
  firstName: string;
  lastName: string;
  email: string;
  phoneNumber: string | null;
  organization: string | null;
  bio: string | null;
  profileImageUrl: string | null;
  isVerified: boolean;
  createdDate: string;
}

export interface UpdateRegularUserProfileRequest {
  firstName?: string;
  lastName?: string;
  phoneNumber?: string;
  organization?: string;
  bio?: string;
}

export interface FarmerStats {
  agriculturePredictions: number;
  aquaculturePredictions: number;
  weatherPredictions: number;
  energyPredictions: number;
  conversations: number;
  totalPredictions: number;
}

// ── Admin ─────────────────────────────────────────────────────────────────────

export interface AdminUserProfile {
  id: number;
  userId: string;
  firstName: string;
  lastName: string;
  email: string;
  phoneNumber: string | null;
  canManageAquaculture: boolean;
  canViewAquacultureReports: boolean;
  canManageAgriculture: boolean;
  canViewAgricultureReports: boolean;
  canManageWeather: boolean;
  canViewWeatherReports: boolean;
  canManageEnergy: boolean;
  canViewEnergyReports: boolean;
  canManageUsers: boolean;
  canViewSystemLogs: boolean;
  createdDate: string;
}

export interface UpdateAdminPermissionsRequest {
  canManageAquaculture?: boolean;
  canViewAquacultureReports?: boolean;
  canManageAgriculture?: boolean;
  canViewAgricultureReports?: boolean;
  canManageWeather?: boolean;
  canViewWeatherReports?: boolean;
  canManageEnergy?: boolean;
  canViewEnergyReports?: boolean;
  canManageUsers?: boolean;
  canViewSystemLogs?: boolean;
}

// ── Admin Dashboard ───────────────────────────────────────────────────────────

export interface AdminDashboardStats {
  users: {
    totalRegularUsers: number;
    totalAdmins: number;
  };
  predictions: {
    agriculture: number;
    aquaculture: number;
    weather: number;
    energy: number;
    total: number;
  };
  llm: {
    totalConversations: number;
    totalMessages: number;
  };
}
