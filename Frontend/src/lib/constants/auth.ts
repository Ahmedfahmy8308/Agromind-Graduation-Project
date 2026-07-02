/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { Wheat, Fish, BarChart2, Briefcase } from 'lucide-react';
import type { Role } from '@/lib/types';

// ── Auth / Onboarding Roles ───────────────────────────────────────────────────

export const ROLES: Role[] = [
  { id: 'farmer', icon: Wheat, label: 'Farmer', color: '#3A8C2F' },
  { id: 'aquaculture', icon: Fish, label: 'Aquaculture', color: '#1ABFA1' },
  { id: 'agritech', icon: BarChart2, label: 'Agri-Tech', color: '#3A8C2F' },
  { id: 'investor', icon: Briefcase, label: 'Investor', color: '#8F664A' },
];
