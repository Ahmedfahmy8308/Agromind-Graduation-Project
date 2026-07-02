/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import apiClient from '../client';
import type { PaginatedHistory } from '@/lib/types/pagination';
import type {
  AdminDashboardStats,
  AdminUserSummary,
  UserStatsResponse,
} from '@/lib/types/Admin';

export type {
  AdminDashboardStats,
  AdminUserSummary,
  UserStatsResponse,
};



/** Get overall system statistics for admin dashboard */
export async function getAdminDashboardStats(): Promise<AdminDashboardStats> {
  const { data } = await apiClient.get<AdminDashboardStats>('/api/admins/dashboard');
  return data;
}

/** Get paginated, searchable user directory */
export async function getUsersList(
  pageNumber = 1,
  pageSize = 10,
  searchTerm?: string,
  role?: string,
): Promise<PaginatedHistory<AdminUserSummary>> {
  const { data } = await apiClient.get<PaginatedHistory<AdminUserSummary>>('/api/admins/users', {
    params: { pageNumber, pageSize, searchTerm, role },
  });
  return data;
}

/** Get usage statistics and details for a specific user */
export async function getUserStats(userId: string): Promise<UserStatsResponse> {
  const { data } = await apiClient.get<UserStatsResponse>(`/api/admins/users/${userId}/stats`);
  return data;
}

/** Toggle a user's active status (block / activate) */
export async function toggleUserActive(userId: string): Promise<{ isActive: boolean }> {
  const { data } = await apiClient.post<{ isActive: boolean }>(`/api/admins/users/${userId}/toggle-active`);
  return data;
}

