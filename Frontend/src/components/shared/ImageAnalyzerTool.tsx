/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useEffect, useRef, useState, type ReactNode } from 'react';
import { motion, AnimatePresence } from 'framer-motion';
import { UploadCloud, X, Loader2, ImageIcon, type LucideIcon } from 'lucide-react';
import { SimpleMarkdownBlock } from '@/components/shared/SimpleMarkdownBlock';
import { formatDouble } from '@/lib/utils/format';

export interface ImageAnalyzerResult {
  title: string;
  subtitle: string;
  confidence: number;
  tone?: 'positive' | 'neutral' | 'negative';
  /** LLM text (often Markdown) — rendered in a formatted block below the short subtitle. */
  llmMarkdown?: string | null;
}

export interface ResultPalette {
  border: string;
  stripe: string;
  title: string;
  label: string;
  chipBg: string;
  chipColor: string;
}

export interface ImageAnalyzerTheme {
  primary: string;
  primaryFaded: string;
  gradient: string;
  cardBg: string;
  cardBorder: string;
  textColor: string;
  textFaded: string;
  previewBg: string;
  cssPrefix: string;
}

interface ImageAnalyzerToolProps {
  icon: LucideIcon;
  title: string;
  accentTitle: string;
  description: string;
  uploadLabel: string;
  uploadTitle: string;
  previewAlt: string;
  analyzeButtonLabel: string;
  analyzingLabel: string;
  resultLabel: string;
  runAnalysis: (file: File) => ImageAnalyzerResult | Promise<ImageAnalyzerResult>;
  analyzeIcon?: LucideIcon;
  theme: ImageAnalyzerTheme;
  negativePalette?: ResultPalette;
  neutralPalette?: ResultPalette;
  footer?: ReactNode;
}

function paletteForTone(
  tone: ImageAnalyzerResult['tone'],
  primary: string,
  gradient: string,
  negativePalette?: ResultPalette,
  neutralPalette?: ResultPalette,
  cssPrefix?: string,
): ResultPalette {
  // Force all tones to aquaculture blue/cyan if aqua
  if (cssPrefix === 'aqua') {
    return {
      border: `${primary}4D`,
      stripe: gradient,
      title: primary,
      label: `${primary}B3`,
      chipBg: `${primary}1A`,
      chipColor: primary,
    };
  }
  if (tone === 'negative') {
    return (
      negativePalette ?? {
        border: 'rgba(248,113,113,0.3)',
        stripe: 'linear-gradient(90deg, #C0392B 0%, #F87171 100%)',
        title: '#F87171',
        label: 'rgba(248,113,113,0.75)',
        chipBg: 'rgba(248,113,113,0.15)',
        chipColor: '#F87171',
      }
    );
  }
  if (tone === 'neutral') {
    return (
      neutralPalette ?? {
        border: 'rgba(248,196,72,0.25)',
        stripe: 'linear-gradient(90deg, #C18A10 0%, #F8C448 100%)',
        title: '#F8C448',
        label: 'rgba(248,196,72,0.7)',
        chipBg: 'rgba(248,196,72,0.1)',
        chipColor: '#F8C448',
      }
    );
  }
  return {
    border: `${primary}4D`,
    stripe: gradient,
    title: primary,
    label: `${primary}B3`,
    chipBg: `${primary}1A`,
    chipColor: primary,
  };
}

export default function ImageAnalyzerTool({
  icon: ToolIcon,
  title,
  accentTitle,
  description,
  uploadLabel,
  uploadTitle,
  previewAlt,
  analyzeButtonLabel,
  analyzingLabel,
  resultLabel,
  runAnalysis,
  analyzeIcon: AnalyzeIcon,
  theme,
  negativePalette,
  neutralPalette,
  footer,
}: ImageAnalyzerToolProps) {
  const [preview, setPreview] = useState<string | null>(null);
  const [filename, setFilename] = useState('');
  const [dragging, setDragging] = useState(false);
  const [loading, setLoading] = useState(false);
  const [result, setResult] = useState<ImageAnalyzerResult | null>(null);
  const fileRef = useRef<HTMLInputElement>(null);
  const selectedFileRef = useRef<File | null>(null);
  const {
    primary,
    primaryFaded,
    gradient,
    cardBg,
    cardBorder,
    textColor,
    textFaded,
    previewBg,
    cssPrefix,
  } = theme;

  const clearImage = useCallback(() => {
    if (preview) URL.revokeObjectURL(preview);
    setPreview(null);
    setFilename('');
    setResult(null);
    selectedFileRef.current = null;
    if (fileRef.current) fileRef.current.value = '';
  }, [preview]);

  useEffect(
    () => () => {
      if (preview) URL.revokeObjectURL(preview);
    },
    [preview],
  );

  const handleFile = useCallback(
    (file: File) => {
      if (!file.type.startsWith('image/')) return;
      if (preview) URL.revokeObjectURL(preview);
      setPreview(URL.createObjectURL(file));
      setFilename(file.name);
      selectedFileRef.current = file;
      setResult(null);
    },
    [preview],
  );

  const onDrop = useCallback(
    (e: React.DragEvent) => {
      e.preventDefault();
      setDragging(false);
      const file = e.dataTransfer.files[0];
      if (file) handleFile(file);
    },
    [handleFile],
  );

  const onFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    if (file) handleFile(file);
  };

  const handleAnalyze = async () => {
    if (!filename || loading) return;
    const file = selectedFileRef.current;
    if (!file) return;
    setResult(null);
    setLoading(true);
    try {
      const out = await Promise.resolve(runAnalysis(file));
      setResult(out);
    } catch (err) {
      setResult({
        title: 'Analysis failed',
        subtitle: err instanceof Error ? err.message : 'Unexpected error. Please try again.',
        confidence: 0,
        tone: 'negative',
      });
    } finally {
      setLoading(false);
    }
  };

  const palette = paletteForTone(
    result?.tone,
    primary,
    gradient,
    negativePalette,
    neutralPalette,
    cssPrefix,
  );
  const EffectiveIcon = AnalyzeIcon ?? ToolIcon;

  return (
    <div className={`${cssPrefix}-tool-page`} style={{ minHeight: '100%', paddingBottom: 60 }}>
      <div
        className={`${cssPrefix}-tool-header`}
        style={{ padding: '28px 36px 20px', flexShrink: 0 }}
      >
        <div style={{ display: 'flex', alignItems: 'center', gap: 12, marginBottom: 4 }}>
          <div
            style={{
              width: 34,
              height: 34,
              borderRadius: 10,
              background: gradient,
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              flexShrink: 0,
            }}
          >
            <ToolIcon size={16} color="#fff" strokeWidth={2.5} />
          </div>
          <h1
            style={{
              fontFamily: "'Inter',sans-serif",
              fontWeight: 700,
              fontSize: 20,
              color: textColor,
              margin: 0,
              lineHeight: 1.2,
            }}
          >
            {title} <span style={{ color: primary }}>{accentTitle}</span>
          </h1>
        </div>
        <p
          className={`${cssPrefix}-header-desc`}
          style={{
            fontFamily: "'Inter',sans-serif",
            fontSize: 13,
            color: textFaded,
            margin: '0 0 0 46px',
            lineHeight: 1.55,
          }}
        >
          {description}
        </p>
      </div>

      <div
        style={{ maxWidth: 820, margin: '0 auto', padding: '0 40px' }}
        className={`${cssPrefix}-tool-content`}
      >
        <div
          className={`${cssPrefix}-form-card`}
          style={{
            background: cardBg,
            border: cardBorder,
            borderRadius: 20,
            padding: '32px 36px',
            backdropFilter: 'blur(20px)',
          }}
        >
          <p
            style={{
              fontFamily: "'Inter',sans-serif",
              fontWeight: 600,
              fontSize: 11,
              letterSpacing: '0.7px',
              textTransform: 'uppercase',
              color: `${primary}B3`,
              marginBottom: 24,
            }}
          >
            {uploadLabel}
          </p>

          {!preview ? (
            <div
              onDragOver={(e) => {
                e.preventDefault();
                setDragging(true);
              }}
              onDragLeave={() => setDragging(false)}
              onDrop={onDrop}
              onClick={() => fileRef.current?.click()}
              role="button"
              tabIndex={0}
              onKeyDown={(e) => e.key === 'Enter' && fileRef.current?.click()}
              style={{
                width: '100%',
                minHeight: 240,
                border: `2px dashed ${dragging ? primary : primaryFaded}`,
                borderRadius: 16,
                display: 'flex',
                flexDirection: 'column',
                alignItems: 'center',
                justifyContent: 'center',
                gap: 14,
                cursor: 'pointer',
                background: dragging ? `${primary}0F` : `${primary}06`,
                transition: 'border-color 0.2s, background 0.2s',
                padding: '40px 24px',
                boxSizing: 'border-box',
                outline: 'none',
              }}
            >
              <div
                style={{
                  width: 64,
                  height: 64,
                  borderRadius: '50%',
                  background: `${primary}1F`,
                  display: 'flex',
                  alignItems: 'center',
                  justifyContent: 'center',
                  border: `1px solid ${primaryFaded}`,
                }}
              >
                <UploadCloud size={28} color={dragging ? primary : primaryFaded} />
              </div>
              <div style={{ textAlign: 'center' }}>
                <p
                  style={{
                    fontFamily: "'Inter',sans-serif",
                    fontWeight: 600,
                    fontSize: 16,
                    color: textColor,
                    margin: 0,
                  }}
                >
                  {dragging ? 'Release to upload' : uploadTitle}
                </p>
                <p
                  style={{
                    fontFamily: "'Inter',sans-serif",
                    fontSize: 13,
                    color: textFaded,
                    margin: '6px 0 0',
                  }}
                >
                  or{' '}
                  <span style={{ color: primary, fontWeight: 500 }}>browse to choose a file</span>
                </p>
                <p
                  style={{
                    fontFamily: "'Inter',sans-serif",
                    fontSize: 11.5,
                    color: `${textFaded}`,
                    marginTop: 8,
                  }}
                >
                  Supported: JPG, PNG, WEBP - Max 10 MB
                </p>
              </div>
              <input
                ref={fileRef}
                type="file"
                accept="image/*"
                onChange={onFileChange}
                style={{ display: 'none' }}
              />
            </div>
          ) : (
            <div style={{ display: 'flex', flexDirection: 'column', gap: 20 }}>
              <div
                style={{
                  position: 'relative',
                  borderRadius: 16,
                  overflow: 'hidden',
                  border: `1px solid ${primary}33`,
                  background: previewBg,
                }}
              >
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img
                  src={preview}
                  alt={previewAlt}
                  style={{ width: '100%', maxHeight: 320, objectFit: 'contain', display: 'block' }}
                />
                <button
                  onClick={clearImage}
                  aria-label="Remove image"
                  style={{
                    position: 'absolute',
                    top: 12,
                    right: 12,
                    width: 32,
                    height: 32,
                    borderRadius: '50%',
                    background: 'rgba(0,0,0,0.65)',
                    border: '1px solid rgba(255,255,255,0.15)',
                    cursor: 'pointer',
                    display: 'flex',
                    alignItems: 'center',
                    justifyContent: 'center',
                    color: '#FFFFFF',
                    backdropFilter: 'blur(8px)',
                  }}
                >
                  <X size={14} />
                </button>
              </div>
              <div style={{ display: 'flex', alignItems: 'center', gap: 10 }}>
                <ImageIcon size={14} color={primaryFaded} />
                <span
                  style={{
                    fontFamily: "'Inter',sans-serif",
                    fontSize: 13,
                    color: textFaded,
                    flex: 1,
                    overflow: 'hidden',
                    textOverflow: 'ellipsis',
                    whiteSpace: 'nowrap',
                  }}
                >
                  {filename}
                </span>
                <button
                  onClick={() => fileRef.current?.click()}
                  style={{
                    background: `${primary}1A`,
                    border: `1px solid ${primary}33`,
                    borderRadius: 8,
                    color: primary,
                    cursor: 'pointer',
                    padding: '5px 12px',
                    fontFamily: "'Inter',sans-serif",
                    fontSize: 12,
                    fontWeight: 500,
                  }}
                >
                  Change
                </button>
                <input
                  ref={fileRef}
                  type="file"
                  accept="image/*"
                  onChange={onFileChange}
                  style={{ display: 'none' }}
                />
              </div>
            </div>
          )}

          <button
            onClick={handleAnalyze}
            disabled={!preview || loading}
            style={{
              marginTop: 28,
              width: '100%',
              height: 52,
              background: !preview || loading ? `${primary}4D` : gradient,
              border: 'none',
              borderRadius: 14,
              cursor: !preview || loading ? 'not-allowed' : 'pointer',
              color: '#FFFFFF',
              fontFamily: "'Inter',sans-serif",
              fontWeight: 700,
              fontSize: 16,
              letterSpacing: '0.3px',
              display: 'flex',
              alignItems: 'center',
              justifyContent: 'center',
              gap: 10,
              transition: 'opacity 0.2s',
              opacity: !preview || loading ? 0.6 : 1,
            }}
          >
            {loading ? (
              <>
                <Loader2 size={18} style={{ animation: 'spin 1s linear infinite' }} />
                {analyzingLabel}
              </>
            ) : (
              <>
                <EffectiveIcon size={18} />
                {analyzeButtonLabel}
              </>
            )}
          </button>
        </div>

        <AnimatePresence>
          {result && (
            <motion.div
              initial={{ opacity: 0, y: 20, scale: 0.97 }}
              animate={{ opacity: 1, y: 0, scale: 1 }}
              exit={{ opacity: 0, y: 10 }}
              transition={{ duration: 0.45, ease: [0.22, 1, 0.36, 1] }}
              style={{ marginTop: 24 }}
            >
              <div
                style={{
                  background: cardBg,
                  border: `1px solid ${palette.border}`,
                  borderRadius: 20,
                  overflow: 'hidden',
                  backdropFilter: 'blur(20px)',
                }}
              >
                <div style={{ height: 4, background: palette.stripe }} />
                <div className={`${cssPrefix}-result-inner`} style={{ padding: '28px 36px 32px' }}>
                  <p
                    style={{
                      fontFamily: "'Inter',sans-serif",
                      fontWeight: 600,
                      fontSize: 11,
                      letterSpacing: '0.7px',
                      textTransform: 'uppercase',
                      color: palette.label,
                      marginBottom: 14,
                    }}
                  >
                    {resultLabel}
                  </p>
                  <div style={{ display: 'flex', alignItems: 'center', gap: 12, flexWrap: 'wrap' }}>
                    <span
                      style={{
                        fontFamily: "'Inter',sans-serif",
                        fontWeight: 800,
                        fontSize: 28,
                        lineHeight: 1,
                        color: palette.title,
                      }}
                    >
                      {result.title}
                    </span>
                    <span
                      style={{
                        fontFamily: "'Inter',sans-serif",
                        fontWeight: 700,
                        fontSize: 12,
                        color: palette.chipColor,
                        background: palette.chipBg,
                        borderRadius: 999,
                        padding: '4px 10px',
                        border: `1px solid ${palette.chipColor}33`,
                      }}
                    >
                      {formatDouble(result.confidence, 1)}% confidence
                    </span>
                  </div>
                  <p
                    style={{
                      marginTop: 12,
                      marginBottom: 0,
                      fontFamily: "'Inter',sans-serif",
                      fontSize: 14,
                      lineHeight: 1.7,
                      color: `${textColor}AD`,
                    }}
                  >
                    {result.subtitle}
                  </p>
                  {result.llmMarkdown?.trim() ? (
                    <div
                      style={{
                        marginTop: 16,
                        padding: '14px 16px',
                        borderRadius: 12,
                        background: 'rgba(255,255,255,0.06)',
                        border: `1px solid ${palette.border}`,
                        color: `${textColor}E6`,
                        fontFamily: "'Inter',sans-serif",
                      }}
                    >
                      <p
                        style={{
                          margin: '0 0 10px',
                          fontSize: 10,
                          fontWeight: 700,
                          letterSpacing: '0.55px',
                          textTransform: 'uppercase',
                          color: palette.label,
                        }}
                      >
                        AI summary
                      </p>
                      <SimpleMarkdownBlock markdown={result.llmMarkdown} />
                    </div>
                  ) : null}
                  <div style={{ marginTop: 20 }}>
                    <div
                      style={{ display: 'flex', justifyContent: 'space-between', marginBottom: 8 }}
                    >
                      <span
                        style={{
                          fontFamily: "'Inter',sans-serif",
                          fontSize: 12,
                          fontWeight: 500,
                          color: textFaded,
                        }}
                      >
                        Model Confidence
                      </span>
                      <span
                        style={{
                          fontFamily: "'Inter',sans-serif",
                          fontSize: 13,
                          fontWeight: 700,
                          color: palette.title,
                        }}
                      >
                        {formatDouble(result.confidence, 1)}%
                      </span>
                    </div>
                    <div
                      style={{
                        height: 8,
                        background: 'rgba(255,255,255,0.06)',
                        borderRadius: 999,
                        overflow: 'hidden',
                      }}
                    >
                      <motion.div
                        initial={{ width: 0 }}
                        animate={{ width: `${Math.max(0, Math.min(100, result.confidence))}%` }}
                        transition={{ duration: 0.9, delay: 0.2, ease: [0.22, 1, 0.36, 1] }}
                        style={{ height: '100%', background: palette.stripe, borderRadius: 999 }}
                      />
                    </div>
                  </div>
                </div>
              </div>
            </motion.div>
          )}
        </AnimatePresence>

        {footer}
      </div>
    </div>
  );
}
