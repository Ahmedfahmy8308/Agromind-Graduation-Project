/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import { Database, BrainCircuit, Lightbulb, Rocket } from 'lucide-react';
import type { Step } from '@/lib/types';

// ── How It Works Steps ────────────────────────────────────────────────────────

export const WORKFLOW_STEPS: Step[] = [
  {
    step: '01',
    icon: Database,
    title: 'Connect Data',
    desc: 'Link your IoT sensors, drones, satellites, and manual logs. AgroMind ingests all data types in real time.',
    color: '#1ABFA1',
  },
  {
    step: '02',
    icon: BrainCircuit,
    title: 'AI Analysis',
    desc: '20 specialized models run continuously — detecting anomalies, forecasting outcomes, and correlating patterns across your operation.',
    color: '#6EC84A',
  },
  {
    step: '03',
    icon: Lightbulb,
    title: 'Smart Insights',
    desc: 'Receive precision alerts, visual dashboards, and plain-language summaries tailored to your crops, ponds, and climate zone.',
    color: '#3A8C2F',
  },
  {
    step: '04',
    icon: Rocket,
    title: 'Take Action',
    desc: 'Approve automated actions or act on AI recommendations. Track outcomes and let the system continuously improve.',
    color: '#F5A623',
  },
];

// Alias kept for components that import STEPS from @/lib/data/constants
export { WORKFLOW_STEPS as STEPS };
