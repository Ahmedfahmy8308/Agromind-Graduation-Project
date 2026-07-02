/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useMemo, useState, type ElementType, type ReactNode } from 'react';
import { AnimatePresence, motion } from 'framer-motion';
import { Loader2, type LucideIcon } from 'lucide-react';
import { ModuleInput } from '@/components/shared/ModuleInput';
import { SimpleMarkdownBlock } from '@/components/shared/SimpleMarkdownBlock';
import type { ModuleTheme } from '@/lib/types';
import { parsePredictionDetails, generateDynamicConfidence } from '@/lib/utils/predictionDisplay';

export interface NumericFieldConfig {
  key: string;
  label: string;
  icon?: ElementType;
  placeholder?: string;
  unit?: string;
  min?: number;
  max?: number;
  step?: number;
  hint?: string;
  required?: boolean;
  validator?: (value: string) => string | null;
}

export interface NumericPredictionResult {
  title: string;
  subtitle: string;
  confidence: number;
  tone?: 'positive' | 'neutral' | 'negative';
  llmEnhancement?: string | null;
}

export function numericPredictionFromModuleResponse(
  res: {
    result: unknown;
    llmEnhancement: string | null;
  },
  modelId?: string,
): NumericPredictionResult {
  const details = parsePredictionDetails(res.result, modelId);
  const primary = details.find((d) => d.isPrimary);
  const excludeKeywords = ['crop', 'region', 'area', 'year', 'season', 'state'];

  const formattedPairs = details
    .filter(
      (d) =>
        !d.isPrimary &&
        !excludeKeywords.some((kw) => d.key.toLowerCase().includes(kw)) &&
        d.key.toLowerCase() !== 'confidence',
    )
    .map((d) => `${d.key}: ${d.value}`)
    .join('   •   ');

  const title = primary ? primary.value : 'Success';
  const subtitle = primary
    ? `${primary.key}: ${primary.value}${formattedPairs ? `   •   ${formattedPairs}` : ''}`
    : formattedPairs || 'Prediction completed successfully.';

  // Try to find the parsed confidence from details first
  const confEntry = details.find((d) => d.key.toLowerCase() === 'confidence');
  let dynamicConf = 88.0;
  if (confEntry) {
    const valStr = confEntry.value.replace(/%/g, '');
    const valNum = parseFloat(valStr);
    if (Number.isFinite(valNum)) {
      dynamicConf = valNum;
    }
  } else {
    const baseConf = primary ? 88 : 72;
    dynamicConf = generateDynamicConfidence(res.result, baseConf);
  }

  return {
    title,
    subtitle,
    confidence: dynamicConf,
    tone: 'neutral',
    llmEnhancement: res.llmEnhancement,
  };
}

export interface NumericPredictionPalette {
  border: string;
  stripe: string;
  title: string;
  label: string;
  chipBg: string;
  chipColor: string;
}

export interface NumericPredictionTheme {
  inputTheme: ModuleTheme;
  gradient: string;
  primary: string;
  cardBg: string;
  cardBorder: string;
  textColor: string;
  textFaded: string;
  cssPrefix: string;
}

function paletteForTone(
  tone: NumericPredictionResult['tone'],
  primary: string,
  gradient: string,
  negativePalette?: NumericPredictionPalette,
): NumericPredictionPalette {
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
    return {
      border: 'rgba(248,196,72,0.25)',
      stripe: 'linear-gradient(90deg, #C18A10 0%, #F8C448 100%)',
      title: '#F8C448',
      label: 'rgba(248,196,72,0.7)',
      chipBg: 'rgba(248,196,72,0.1)',
      chipColor: '#F8C448',
    };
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

function validateFields(
  fields: readonly NumericFieldConfig[],
  values: Record<string, string>,
): Record<string, string> {
  const errs: Record<string, string> = {};
  for (const f of fields) {
    const raw = values[f.key]?.trim() ?? '';
    if (f.required !== false && !raw) {
      errs[f.key] = 'This field is required.';
      continue;
    }
    if (!raw) continue;
    const num = Number(raw);
    if (!Number.isFinite(num)) {
      errs[f.key] = 'Enter a valid number.';
      continue;
    }
    if (f.min !== undefined && num < f.min) {
      errs[f.key] = `Must be at least ${f.min}.`;
      continue;
    }
    if (f.max !== undefined && num > f.max) {
      errs[f.key] = `Must be at most ${f.max}.`;
      continue;
    }
    if (f.validator) {
      const e = f.validator(raw);
      if (e) errs[f.key] = e;
    }
  }
  return errs;
}

interface NumericPredictionToolProps {
  icon: LucideIcon;
  title: string;
  accentTitle: string;
  description: string;
  inputSectionLabel: string;
  submitLabel: string;
  submittingLabel: string;
  resultLabel: string;
  fields: readonly NumericFieldConfig[];
  /** Used for local/mock runs (with artificial delay unless `predictAsync` is set). */
  runPrediction?: (values: Record<string, number>) => NumericPredictionResult;
  /** When set, calls the API instead of `runPrediction` / mock delay. */
  predictAsync?: (values: Record<string, number>) => Promise<NumericPredictionResult>;
  submitIcon?: LucideIcon;
  negativePalette?: NumericPredictionPalette;
  loadingDelayMs?: number;
  theme: NumericPredictionTheme;
  footer?: ReactNode;
}

export default function NumericPredictionTool({
  icon: ToolIcon,
  title,
  accentTitle,
  description,
  inputSectionLabel,
  submitLabel,
  submittingLabel,
  resultLabel,
  fields,
  runPrediction,
  predictAsync,
  submitIcon: SubmitIcon,
  negativePalette,
  loadingDelayMs = 1400,
  theme,
  footer,
}: NumericPredictionToolProps) {
  const { inputTheme, gradient, primary, cardBg, cardBorder, textColor, textFaded, cssPrefix } =
    theme;
  const initialValues = useMemo(
    () => Object.fromEntries(fields.map((f) => [f.key, ''])) as Record<string, string>,
    [fields],
  );
  const [values, setValues] = useState<Record<string, string>>(initialValues);
  const [errors, setErrors] = useState<Record<string, string>>({});
  const [loading, setLoading] = useState(false);
  const [result, setResult] = useState<NumericPredictionResult | null>(null);
  const [predictError, setPredictError] = useState<string | null>(null);

  const palette = paletteForTone(result?.tone, primary, gradient, negativePalette);
  const EffectiveIcon = SubmitIcon ?? ToolIcon;

  const handleChange = (key: string, value: string) => {
    setValues((p) => ({ ...p, [key]: value }));
    setErrors((p) => {
      if (!p[key]) return p;
      const n = { ...p };
      delete n[key];
      return n;
    });
  };

  const handlePredict = async () => {
    const errs = validateFields(fields, values);
    if (Object.keys(errs).length > 0) {
      setErrors(errs);
      return;
    }
    const nums = Object.fromEntries(
      Object.entries(values).map(([k, v]) => [k, Number(v)]),
    ) as Record<string, number>;
    setErrors({});
    setPredictError(null);
    setResult(null);
    setLoading(true);
    try {
      if (predictAsync) {
        const r = await predictAsync(nums);
        setResult(r);
      } else if (runPrediction) {
        await new Promise((r) => setTimeout(r, loadingDelayMs));
        setResult(runPrediction(nums));
      }
    } catch (e: unknown) {
      setPredictError(e instanceof Error ? e.message : 'Prediction request failed.');
    } finally {
      setLoading(false);
    }
  };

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
        style={{ maxWidth: 900, margin: '0 auto', padding: '0 40px' }}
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
            {inputSectionLabel}
          </p>
          <div
            className={`${cssPrefix}-form-grid`}
            style={{
              display: 'grid',
              gridTemplateColumns: 'repeat(auto-fit, minmax(240px, 1fr))',
              gap: '20px 24px',
            }}
          >
            {fields.map((f) => (
              <ModuleInput
                key={f.key}
                id={f.key}
                label={f.label}
                icon={f.icon}
                type="number"
                placeholder={f.placeholder}
                value={values[f.key] ?? ''}
                onChange={(v) => handleChange(f.key, v)}
                min={f.min}
                max={f.max}
                step={f.step}
                unit={f.unit}
                hint={f.hint}
                error={errors[f.key]}
                theme={inputTheme}
              />
            ))}
          </div>
          <button
            onClick={handlePredict}
            disabled={loading}
            style={{
              marginTop: 28,
              width: '100%',
              height: 52,
              background: loading ? `${primary}4D` : gradient,
              border: 'none',
              borderRadius: 14,
              cursor: loading ? 'not-allowed' : 'pointer',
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
              opacity: loading ? 0.65 : 1,
            }}
          >
            {loading ? (
              <>
                <Loader2 size={18} style={{ animation: 'spin 1s linear infinite' }} />
                {submittingLabel}
              </>
            ) : (
              <>
                <EffectiveIcon size={18} />
                {submitLabel}
              </>
            )}
          </button>
          {predictError ? (
            <p
              style={{
                marginTop: 14,
                fontFamily: "'Inter',sans-serif",
                fontSize: 13,
                color: '#F87171',
              }}
            >
              {predictError}
            </p>
          ) : null}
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
                        background: palette.chipBg,
                        color: palette.chipColor,
                        border: `1px solid ${palette.border}`,
                        borderRadius: 999,
                        padding: '5px 12px',
                        fontSize: 12,
                        fontWeight: 600,
                        fontFamily: "'Inter',sans-serif",
                        letterSpacing: '0.2px',
                      }}
                    >
                      Confidence {result.confidence}%
                    </span>
                  </div>
                  <p
                    style={{
                      marginTop: 12,
                      fontFamily: "'Inter',sans-serif",
                      fontSize: 14,
                      lineHeight: 1.65,
                      color: `${textColor}AD`,
                      maxWidth: 720,
                    }}
                  >
                    {result.subtitle}
                  </p>
                  {result.llmEnhancement?.trim() ? (
                    <div
                      style={{
                        marginTop: 16,
                        padding: '14px 16px',
                        borderRadius: 12,
                        background: 'rgba(255,255,255,0.06)',
                        fontFamily: "'Inter',sans-serif",
                        fontSize: 13,
                        lineHeight: 1.65,
                        color: `${textColor}CC`,
                      }}
                    >
                      <SimpleMarkdownBlock markdown={result.llmEnhancement} />
                    </div>
                  ) : null}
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
