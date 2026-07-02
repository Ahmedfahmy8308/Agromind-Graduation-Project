/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
import type { Metadata } from 'next';
import { notFound } from 'next/navigation';
import ChatLayout from './_components/ChatLayout';
import { getChatTheme, CHAT_THEMES } from '@/lib/themes/chat-themes';

interface PageProps {
  params: Promise<{ theme: string }>;
}

export function generateStaticParams() {
  return Object.keys(CHAT_THEMES).map((id) => ({ theme: id }));
}

export async function generateMetadata({ params }: PageProps): Promise<Metadata> {
  const { theme: themeId } = await params;
  const validIds = Object.keys(CHAT_THEMES);
  if (!validIds.includes(themeId)) return {};
  const theme = getChatTheme(themeId);
  const label = theme.aiLabel;
  return {
    title: `${label} — AgroMind`,
    description: theme.welcomeSubtitle,
  };
}

export default async function ChatPage({ params }: PageProps) {
  const { theme: themeId } = await params;

  const validIds = Object.keys(CHAT_THEMES);
  if (!validIds.includes(themeId)) {
    notFound();
  }

  const theme = getChatTheme(themeId);

  return <ChatLayout theme={theme} />;
}
