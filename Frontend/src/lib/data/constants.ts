/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
// ── Re-exports from canonical source ─────────────────────────────────────────
export { PLATFORM_STATS, MODEL_TYPES, LLM_FEATURES, TRUST_BADGES } from '../constants/platform';

export { FEATURES } from '../constants/features';

export { MODULES, ONBOARDING_MODULES } from '../constants/modules';

export { WORKFLOW_STEPS, STEPS } from '../constants/workflow';

export {
  NAV_LINKS,
  HERO_STATS,
  QUICK_LINKS,
  MODULE_LINKS,
  LEGAL_LINKS,
} from '../constants/navigation';

export { ROLES } from '../constants/auth';

// ── Demo chat messages (landing LLM Advisory section) ────────────────────────
import type { ChatMessage } from '@/lib/types';

export const CHAT_MESSAGES: ChatMessage[] = [
  {
    role: 'user',
    text: "What's causing the low DO levels in Pond B this morning?",
  },
  {
    role: 'ai',
    text: 'Based on overnight sensor data, Pond B shows DO at 3.2 mg/L — below the 5 mg/L threshold. Contributing factors: water temperature rose to 32°C overnight (reduces O₂ solubility) and feed load was 40% above optimal yesterday. I recommend activating Aerator 3 immediately and reducing feed by 25% for the next 48 hours.',
  },
  {
    role: 'user',
    text: 'Should I harvest this week or wait?',
  },
  {
    role: 'ai',
    text: 'Market price forecast shows a 12% increase in the next 10 days. Fish are at 87% of target weight. My recommendation: wait 7–10 days for optimal revenue — projected gain of ~$4,200 on your current inventory. However, if DO stress continues, early harvest may be the safer option.',
  },
];
