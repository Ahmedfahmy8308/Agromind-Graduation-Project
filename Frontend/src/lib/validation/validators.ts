/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
/** Validate email format */
export function isValidEmail(email: string): boolean {
  const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
  return emailRegex.test(email);
}

/** Validate password strength (min 8 chars, 1 uppercase, 1 lowercase, 1 digit) */
export function isStrongPassword(password: string): boolean {
  const passwordRegex = /^(?=.*[a-z])(?=.*[A-Z])(?=.*\d).{8,}$/;
  return passwordRegex.test(password);
}

/** Validate phone number (basic, E.164-compatible) */
export function isValidPhone(phone: string): boolean {
  const phoneRegex = /^\+?[\d\s\-()]{10,}$/;
  return phoneRegex.test(phone);
}

/** Check that a number falls within [min, max] inclusive */
export function isInRange(value: number, min: number, max: number): boolean {
  return value >= min && value <= max;
}

/** Strip characters that are not alphanumeric, spaces, hyphens, or underscores */
export function sanitizeString(str: string): string {
  return str.replace(/[^a-zA-Z0-9\s\-_]/g, '');
}
