/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { OnboardingCard } from './onboardingData';

export function ArrowSvg({ color }: { color: string }) {
  return (
    <svg
      className="ob-arrow-svg"
      width="48"
      height="24"
      viewBox="0 0 48 24"
      fill="none"
      xmlns="http://www.w3.org/2000/svg"
    >
      <path
        d="M2 12H44M38 6L44 12L38 18"
        stroke={color}
        strokeWidth="1.5"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
    </svg>
  );
}

export const cardStyles = (card: OnboardingCard, hovered: boolean) => ({
  position: 'relative' as const,
  overflow: 'hidden' as const,
  background: 'rgba(15, 35, 25, 0.4)',
  border: `1px solid rgba(${card.accentColorRgb}, ${hovered ? 0.45 : 0.18})`,
  backdropFilter: 'blur(30px)',
  WebkitBackdropFilter: 'blur(30px)',
  borderRadius: '24px',
  boxShadow: hovered
    ? `0 8px 40px -8px rgba(${card.accentColorRgb}, 0.22), 0 2px 8px rgba(0,0,0,0.4)`
    : '0 2px 8px rgba(0,0,0,0.25)',
  transition: 'border-color 0.2s ease, box-shadow 0.2s ease, transform 0.2s ease',
  transform: hovered ? 'translateY(-4px)' : 'translateY(0)',
  height: '100%',
});
