/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Stats Types ───────────────────────────────────────────────────────────────

export interface Stat {
  value: string;
  label: string;
}

export interface DetailedStat {
  value: number;
  suffix: string;
  label: string;
  sub: string;
}
