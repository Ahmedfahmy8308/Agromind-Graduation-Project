/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Users API Client ───────────────────────────────────────────────────────────

import apiClient from '../client';
import type {
  RegularUserProfile,
  UpdateRegularUserProfileRequest,
  FarmerStats,
  AdminUserProfile,
  UpdateAdminPermissionsRequest,
  AdminDashboardStats,
  PagedResult,
} from '@/lib/types/Users';

// ── Farmer (Regular User) ──────────────────────────────────────────────────────

/**
 * Get the current authenticated farmer's profile (same route as Farmers client; distinct name for barrel exports).
 */
export async function getRegularUserFarmerProfile(): Promise<RegularUserProfile> {
  const { data } = await apiClient.get<RegularUserProfile>('/api/farmers/profile');
  return data;
}

/**
 * Update the current farmer's profile fields.
 */
export async function updateRegularUserFarmerProfile(
  request: UpdateRegularUserProfileRequest,
): Promise<void> {
  await apiClient.put('/api/farmers/profile', request);
}

/**
 * Get all farmers — Admin only.
 */
export async function getAllFarmers(
  pageNumber = 1,
  pageSize = 10,
  searchTerm?: string,
): Promise<PagedResult<RegularUserProfile>> {
  const { data } = await apiClient.get<PagedResult<RegularUserProfile>>('/api/farmers', {
    params: { pageNumber, pageSize, searchTerm },
  });
  return data;
}

/**
 * Get the current farmer's prediction and conversation usage statistics.
 */
export async function getMyStats(): Promise<FarmerStats> {
  const { data } = await apiClient.get<FarmerStats>('/api/farmers/my-stats');
  return data;
}

// ── Admin ──────────────────────────────────────────────────────────────────────

/**
 * Get an admin's profile by their user ID — Admin only.
 */
export async function getAdminProfile(userId: string): Promise<AdminUserProfile> {
  const { data } = await apiClient.get<AdminUserProfile>(`/api/admins/${userId}`);
  return data;
}

/**
 * Get all admin users — Admin only.
 */
export async function getAllAdmins(
  pageNumber = 1,
  pageSize = 10,
  searchTerm?: string,
): Promise<PagedResult<AdminUserProfile>> {
  const { data } = await apiClient.get<PagedResult<AdminUserProfile>>('/api/admins', {
    params: { pageNumber, pageSize, searchTerm },
  });
  return data;
}

/**
 * Create an admin profile for an existing user — Admin only.
 */
export async function createAdminProfile(userId: string): Promise<void> {
  await apiClient.post(`/api/admins/${userId}`);
}

/**
 * Update an admin user's module permissions — Admin only.
 */
export async function updateAdminPermissions(
  userId: string,
  request: UpdateAdminPermissionsRequest,
): Promise<void> {
  await apiClient.patch(`/api/admins/${userId}/permissions`, request);
}

/**
 * Get overall system statistics for the admin dashboard — Admin only.
 */
export async function getAdminDashboardStats(): Promise<AdminDashboardStats> {
  const { data } = await apiClient.get<AdminDashboardStats>('/api/admins/dashboard');
  return data;
}
