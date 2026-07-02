/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { ElementType } from 'react';

export interface ModuleThemeConfig {
  // Colors
  primary: string;
  primaryFaded: string;
  gradient: string;
  background: string;
  backgroundFocused: string;
  textColor: string;
  textFaded: string;
  borderColor: string;
  activeBg: string;
  errorColor?: string;

  // Sidebar
  sidebarBg: string;
  sidebarBorder: string;

  // Layout
  layoutBg: string;
  layoutMainBg?: string;
  layoutMainBorder?: string;

  // Icons
  icon: ElementType;
  label: string;
}

export const MODULE_THEMES = {
  agriculture: {
    primary: '#6EC84A',
    primaryFaded: 'rgba(110,200,74,0.45)',
    gradient: 'linear-gradient(135deg, #3A8C2F 0%, #6EC84A 100%)',
    background: '#0D2B1A',
    backgroundFocused: 'rgba(13,43,26,0.95)',
    textColor: '#E0E8E8',
    textFaded: 'rgba(224,232,232,0.38)',
    borderColor: 'rgba(110,200,74,0.10)',
    activeBg: 'rgba(110,200,74,0.14)',
    errorColor: 'rgba(110,200,74,0.85)',
    sidebarBg: '#0A1F12',
    sidebarBorder: 'rgba(110,200,74,0.10)',
    layoutBg: '#091409',
    label: 'Agriculture Tools',
  } as const,

  aquaculture: {
    primary: '#7AD2D2',
    primaryFaded: 'rgba(122,210,210,0.45)',
    gradient: 'linear-gradient(135deg, #2B7777 0%, #77CBCB 100%)',
    background: '#052331',
    backgroundFocused: 'rgba(5,35,49,0.95)',
    textColor: '#E0E8E8',
    textFaded: 'rgba(224,232,232,0.38)',
    borderColor: 'rgba(122,210,210,0.10)',
    activeBg: 'rgba(122,210,210,0.13)',
    errorColor: '#F87171',
    sidebarBg: '#02161F',
    sidebarBorder: 'rgba(122,210,210,0.10)',
    layoutBg: '#020E14',
    label: 'Aquaculture Tools',
  } as const,

  energy: {
    primary: '#BC9A7E',
    primaryFaded: 'rgba(188,154,126,0.50)',
    gradient: 'linear-gradient(135deg, #543419 0%, #98775C 70%, #BC9A7E 100%)',
    background: '#2A180A',
    backgroundFocused: 'rgba(42,24,10,0.95)',
    textColor: '#F5EDE4',
    textFaded: 'rgba(245,237,228,0.38)',
    borderColor: 'rgba(188,154,126,0.18)',
    activeBg: 'rgba(255,255,255,0.13)',
    errorColor: '#F87171',
    sidebarBg: '#714836',
    sidebarBorder: 'rgba(188,154,126,0.18)',
    layoutBg: '#714836',
    layoutMainBg: 'rgba(113,72,54,0.72)',
    layoutMainBorder: '#47281A',
    label: 'Energy Tools',
  } as const,

  weather: {
    primary: '#FF750B',
    primaryFaded: 'rgba(192,103,34,0.50)',
    gradient: 'linear-gradient(135deg, #C06722 0%, #EDA268 100%)',
    background: '#452004',
    backgroundFocused: 'rgba(69,32,4,0.95)',
    textColor: '#FFF3EC',
    textFaded: 'rgba(255,243,236,0.38)',
    borderColor: 'rgba(255,117,11,0.18)',
    activeBg: 'rgba(255,255,255,0.14)',
    errorColor: '#F87171',
    sidebarBg: '#A84E09',
    sidebarBorder: 'rgba(255,117,11,0.18)',
    layoutBg: '#A84E09',
    layoutMainBg: 'rgba(145,86,34,0.47)',
    layoutMainBorder: '#FF750B',
    label: 'Weather Tools',
  } as const,
} as const;

export type ModuleName = keyof typeof MODULE_THEMES;

import type { ImageAnalyzerTheme } from '@/components/shared/ImageAnalyzerTool';
import type { ModuleUITheme } from '@/components/shared/ModuleUI';

/** Pre-built ImageAnalyzerTheme objects for each module */
export const IMAGE_ANALYZER_THEMES: Record<'agriculture' | 'aquaculture', ImageAnalyzerTheme> = {
  agriculture: {
    primary: '#6EC84A',
    primaryFaded: 'rgba(110,200,74,0.45)',
    gradient: 'linear-gradient(135deg, #3A8C2F 0%, #6EC84A 100%)',
    cardBg: 'rgba(9,25,14,0.85)',
    cardBorder: '1px solid rgba(110,200,74,0.14)',
    textColor: '#E0E8E8',
    textFaded: 'rgba(224,232,232,0.50)',
    previewBg: '#0D2B1A',
    cssPrefix: 'agro',
  },
  aquaculture: {
    primary: '#7AD2D2',
    primaryFaded: 'rgba(122,210,210,0.45)',
    gradient: 'linear-gradient(135deg, #2B7777 0%, #77CBCB 100%)',
    cardBg: 'rgba(5,35,49,0.85)',
    cardBorder: '1px solid rgba(122,210,210,0.14)',
    textColor: '#E0F0F0',
    textFaded: 'rgba(224,240,240,0.50)',
    previewBg: '#031C2B',
    cssPrefix: 'aqua',
  },
};

/** Pre-built ModuleUITheme objects for each module */
export const MODULE_UI_THEMES: Record<
  'agriculture' | 'aquaculture' | 'weather' | 'energy',
  ModuleUITheme
> = {
  agriculture: {
    gradient: 'linear-gradient(135deg, #3A8C2F 0%, #6EC84A 100%)',
    primary: '#6EC84A',
    textColor: '#E0E8E8',
    textFaded: 'rgba(224,232,232,0.50)',
    cardBg: 'rgba(9,25,14,0.85)',
    cardBorder: '1px solid rgba(110,200,74,0.14)',
    cssPrefix: 'agro',
  },
  aquaculture: {
    gradient: 'linear-gradient(135deg, #2B7777 0%, #77CBCB 100%)',
    primary: '#7AD2D2',
    textColor: '#E0F0F0',
    textFaded: 'rgba(224,240,240,0.50)',
    cardBg: 'rgba(5,35,49,0.85)',
    cardBorder: '1px solid rgba(122,210,210,0.14)',
    cssPrefix: 'aqua',
  },
  weather: {
    gradient: 'linear-gradient(135deg, #C06722 0%, #EDA268 100%)',
    primary: '#FF750B',
    textColor: '#FFF3EC',
    textFaded: 'rgba(255,255,255,0.50)',
    cardBg: 'rgba(168,78,9,0.85)',
    cardBorder: '1px solid #FF750B',
    cssPrefix: 'wthr',
  },
  energy: {
    gradient: 'linear-gradient(135deg, #543419 0%, #98775C 70%, #BC9A7E 100%)',
    primary: '#BC9A7E',
    textColor: '#F5EDE4',
    textFaded: 'rgba(245,237,228,0.50)',
    cardBg: 'rgba(113,72,54,0.72)',
    cardBorder: '1px solid #47281A',
    cssPrefix: 'nrgy',
  },
};
