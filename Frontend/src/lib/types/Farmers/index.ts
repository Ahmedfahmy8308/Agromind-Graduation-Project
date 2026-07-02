/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
export interface FarmerStats {
  agriculturePredictions: number;
  aquaculturePredictions: number;
  weatherPredictions: number;
  energyPredictions: number;
  conversations: number;
  totalPredictions: number;
}

export interface FarmerProfile {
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

export interface UpdateFarmerProfileRequest {
  firstName?: string;
  lastName?: string;
  phoneNumber?: string;
  organization?: string;
  bio?: string;
}
