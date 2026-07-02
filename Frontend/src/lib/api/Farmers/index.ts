/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import apiClient from '../client';
import type { FarmerProfile, FarmerStats, UpdateFarmerProfileRequest } from '@/lib/types/Farmers';

export async function getFarmerProfile(): Promise<FarmerProfile> {
  const { data } = await apiClient.get<FarmerProfile>('/api/Farmers/profile');
  return data;
}

export async function updateFarmerProfile(request: UpdateFarmerProfileRequest): Promise<void> {
  await apiClient.put('/api/Farmers/profile', request);
}

export async function getFarmerStats(): Promise<FarmerStats> {
  const { data } = await apiClient.get<FarmerStats>('/api/Farmers/my-stats');
  return data;
}
