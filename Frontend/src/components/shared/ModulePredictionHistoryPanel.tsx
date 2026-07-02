/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { useCallback, useEffect, useState } from 'react';
import { ChevronDown, ChevronRight, History, Loader2 } from 'lucide-react';
import type { PaginatedHistory } from '@/lib/types/pagination';
import { SimpleMarkdownBlock } from '@/components/shared/SimpleMarkdownBlock';
import { resolveBackendAssetUrl } from '@/lib/utils/mediaUrl';
import { parsePredictionDetails, humanizeKeyString } from '@/lib/utils/predictionDisplay';
import { formatDateTime } from '@/lib/utils/format';
import {
  hourRowsFromShortTermResult,
  SkyIcon,
  TempBar,
} from '@/app/models/weather/short-term-prediction/_components/forecastUtils';

export type PredictionHistoryRow = {
  id: number;
  createdAt: string;
  aiResultJson: string;
  llmEnhancement: string | null;
  imageUrl?: string | null;
  /** Stored request snapshot (camelCase JSON) from API */
  requestJson?: string | null;
  /** Legacy field name used by older energy / weather DTOs */
  inputJson?: string | null;
};

function requestPayload(row: PredictionHistoryRow): string | null {
  return row.requestJson ?? row.inputJson ?? null;
}

function renderFormattedInput(
  req: string | null | undefined,
  accentColor: string,
  hasTopLevelImage: boolean,
  modelId?: string,
) {
  if (!req) {
    return (
      <div style={{ color: 'rgba(255,255,255,0.4)', fontSize: 12 }}>
        Image-only or legacy run — details not stored separately.
      </div>
    );
  }
  let parsed: Record<string, unknown> = {};
  try {
    parsed = JSON.parse(req);
  } catch {
    return <div style={{ color: '#E0E8E8', fontSize: 12 }}>{req}</div>;
  }

  if (modelId === 'solar-forecast') {
    const sequence = parsed.sequence;
    if (Array.isArray(sequence) && sequence.length > 0) {
      const plantId = parsed.plantId ? String(parsed.plantId) : 'Plant_1';
      const lastRow = sequence[sequence.length - 1];
      if (Array.isArray(lastRow) && lastRow.length >= 4) {
        const irradiation = lastRow[1];
        const ambientTemp = lastRow[2];
        const moduleTemp = lastRow[3];

        const itemStyle: React.CSSProperties = {
          display: 'flex',
          alignItems: 'center',
          gap: 6,
          background: 'rgba(255,255,255,0.04)',
          border: `1px solid ${accentColor}25`,
          borderRadius: 10,
          padding: '6px 12px',
          fontFamily: "'Inter', sans-serif",
          fontSize: 12,
        };
        const labelStyle: React.CSSProperties = { color: 'rgba(224,232,232,0.55)' };
        const valStyle: React.CSSProperties = { fontWeight: 600, color: '#FFFFFF' };

        return (
          <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
            <div style={{ fontSize: 12, color: 'rgba(255,255,255,0.7)', fontWeight: 500 }}>
              Analyzed 24 hours of solar measurements
            </div>
            <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
              <div style={itemStyle}>
                <span style={labelStyle}>Plant ID:</span>
                <span style={valStyle}>{plantId}</span>
              </div>
              <div style={itemStyle}>
                <span style={labelStyle}>Irradiation (Latest):</span>
                <span style={valStyle}>{irradiation} W/m²</span>
              </div>
              <div style={itemStyle}>
                <span style={labelStyle}>Ambient Temp (Latest):</span>
                <span style={valStyle}>{ambientTemp} °C</span>
              </div>
              <div style={itemStyle}>
                <span style={labelStyle}>Module Temp (Latest):</span>
                <span style={valStyle}>{moduleTemp} °C</span>
              </div>
            </div>
          </div>
        );
      }
    }
  }

  if (modelId === 'energy-consumption') {
    const sequence = parsed.sequence;
    if (Array.isArray(sequence) && sequence.length > 0) {
      const lastRow = sequence[sequence.length - 1];
      if (Array.isArray(lastRow) && lastRow.length >= 3) {
        const z1 = lastRow[0];
        const z2 = lastRow[1];
        const z3 = lastRow[2];
        const hoursAhead = parsed.hours_ahead !== undefined ? Number(parsed.hours_ahead) : 1;

        const itemStyle: React.CSSProperties = {
          display: 'flex',
          alignItems: 'center',
          gap: 6,
          background: 'rgba(255,255,255,0.04)',
          border: `1px solid ${accentColor}25`,
          borderRadius: 10,
          padding: '6px 12px',
          fontFamily: "'Inter', sans-serif",
          fontSize: 12,
        };
        const labelStyle: React.CSSProperties = { color: 'rgba(224,232,232,0.55)' };
        const valStyle: React.CSSProperties = { fontWeight: 600, color: '#FFFFFF' };

        return (
          <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
            <div style={{ fontSize: 12, color: 'rgba(255,255,255,0.7)', fontWeight: 500 }}>
              Analyzed 24 hours of load measurements
            </div>
            <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
              <div style={itemStyle}>
                <span style={labelStyle}>Zone 1 (Latest):</span>
                <span style={valStyle}>{z1} kW</span>
              </div>
              <div style={itemStyle}>
                <span style={labelStyle}>Zone 2 (Latest):</span>
                <span style={valStyle}>{z2} kW</span>
              </div>
              <div style={itemStyle}>
                <span style={labelStyle}>Zone 3 (Latest):</span>
                <span style={valStyle}>{z3} kW</span>
              </div>
              <div style={itemStyle}>
                <span style={labelStyle}>Forecast Horizon:</span>
                <span style={valStyle}>
                  {hoursAhead} hour{hoursAhead > 1 ? 's' : ''}
                </span>
              </div>
            </div>
          </div>
        );
      }
    }
  }

  const entries = Object.entries(parsed).filter(([, v]) => v !== null && v !== '');
  if (entries.length === 0) {
    return (
      <div style={{ color: 'rgba(255,255,255,0.4)', fontSize: 12 }}>No parameters recorded.</div>
    );
  }

  const imageField = entries.find(
    ([k, v]) =>
      (k.toLowerCase().includes('image') ||
        k.toLowerCase().includes('file') ||
        k.toLowerCase().includes('photo')) &&
      typeof v === 'string' &&
      (v.startsWith('http') ||
        v.startsWith('/') ||
        v.endsWith('.png') ||
        v.endsWith('.jpg') ||
        v.endsWith('.jpeg')),
  );

  const formatInputValue = (val: unknown): string => {
    const str = String(val).trim();
    if (str.includes(',') && str.length > 50) {
      const parts = str.split(',');
      if (parts.length > 5) {
        return `${parts.slice(0, 4).join(', ')}... (+${parts.length - 4} items)`;
      }
    }
    return str;
  };

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 10 }}>
      {imageField && !hasTopLevelImage && (
        <div
          style={{
            width: '100%',
            maxWidth: 240,
            borderRadius: 8,
            overflow: 'hidden',
            background: 'rgba(0,0,0,0.2)',
          }}
        >
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img
            src={resolveBackendAssetUrl(imageField[1] as string) ?? undefined}
            alt="Input Visual"
            style={{ width: '100%', objectFit: 'cover' }}
          />
        </div>
      )}
      <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap' }}>
        {entries.map(([k, v]) => {
          if (imageField && k === imageField[0]) return null;
          return (
            <div
              key={k}
              style={{
                display: 'flex',
                alignItems: 'center',
                gap: 6,
                background: 'rgba(255,255,255,0.04)',
                border: `1px solid ${accentColor}25`,
                borderRadius: 10,
                padding: '6px 12px',
                fontFamily: "'Inter', sans-serif",
                fontSize: 12,
              }}
            >
              <span style={{ color: 'rgba(224,232,232,0.55)' }}>{humanizeKeyString(k)}:</span>
              <span style={{ fontWeight: 600, color: '#FFFFFF' }}>{formatInputValue(v)}</span>
            </div>
          );
        })}
      </div>
    </div>
  );
}

function renderFormattedResponse(
  raw: string | null | undefined,
  accentColor: string,
  modelId?: string,
  inputJson?: string | null,
) {
  const excludeKeywords = ['crop', 'region', 'area', 'year', 'season', 'state'];
  const details = parsePredictionDetails(raw, modelId, inputJson ?? undefined);
  const secondary = details.filter(
    (d) => !d.isPrimary && !excludeKeywords.some((kw) => d.key.toLowerCase().includes(kw)),
  );
  const renderValueText = (val: string) => {
    if (val.startsWith('{')) {
      try {
        const obj = JSON.parse(val) as Record<string, unknown>;
        return (
          <div style={{ display: 'flex', gap: 6, flexWrap: 'wrap', marginTop: 4 }}>
            {Object.entries(obj).map(([subK, subV]) => (
              <span
                key={subK}
                style={{
                  background: 'rgba(255,255,255,0.06)',
                  padding: '2px 6px',
                  borderRadius: 6,
                  fontSize: 10,
                  border: '1px solid rgba(255,255,255,0.08)',
                }}
              >
                <strong style={{ color: 'rgba(255,255,255,0.5)' }}>
                  {humanizeKeyString(subK)}:
                </strong>{' '}
                {String(subV)}
              </span>
            ))}
          </div>
        );
      } catch {
        // fallback to normal rendering
      }
    }
    return <span style={{ fontWeight: 600, color: '#E0E8E8' }}>{val}</span>;
  };

  if (modelId === 'short-term-prediction') {
    let hourRows = null;
    try {
      hourRows = hourRowsFromShortTermResult(JSON.parse(raw ?? ''));
    } catch {
      // ignore
    }
    if (hourRows && hourRows.length > 0) {
      return (
        <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
          <div
            style={{
              fontSize: 10,
              fontWeight: 700,
              color: 'rgba(224,232,232,0.4)',
              letterSpacing: '0.5px',
              textTransform: 'uppercase',
            }}
          >
            6-Hour Forecast
          </div>
          {/* Table headers */}
          <div
            style={{
              display: 'grid',
              gridTemplateColumns: '110px 1fr 72px 96px 72px',
              alignItems: 'center',
              gap: 8,
              padding: '4px 18px',
            }}
          >
            <span
              style={{
                fontSize: 9,
                fontWeight: 700,
                color: 'rgba(224,232,232,0.5)',
                textTransform: 'uppercase',
                letterSpacing: '1px',
              }}
            >
              Hour
            </span>
            <span
              style={{
                fontSize: 9,
                fontWeight: 700,
                color: 'rgba(224,232,232,0.5)',
                textTransform: 'uppercase',
                letterSpacing: '1px',
                textAlign: 'right',
              }}
            >
              Temp
            </span>
            <span
              style={{
                fontSize: 9,
                fontWeight: 700,
                color: 'rgba(224,232,232,0.5)',
                textTransform: 'uppercase',
                letterSpacing: '1px',
                textAlign: 'right',
              }}
            >
              Humidity
            </span>
            <span
              style={{
                fontSize: 9,
                fontWeight: 700,
                color: 'rgba(224,232,232,0.5)',
                textTransform: 'uppercase',
                letterSpacing: '1px',
                textAlign: 'right',
              }}
            >
              Pressure
            </span>
            <span
              style={{
                fontSize: 9,
                fontWeight: 700,
                color: 'rgba(224,232,232,0.5)',
                textTransform: 'uppercase',
                letterSpacing: '1px',
                textAlign: 'right',
              }}
            >
              Wind
            </span>
          </div>
          {/* Rows */}
          <div style={{ display: 'flex', flexDirection: 'column', gap: 6 }}>
            {hourRows.map((row, i) => (
              <div
                key={row.label}
                className="wthr-forecast-row"
                style={{
                  display: 'grid',
                  gridTemplateColumns: '110px 1fr 72px 96px 72px',
                  alignItems: 'center',
                  gap: 8,
                  padding: '10px 18px',
                  background: i % 2 === 0 ? 'rgba(255,255,255,0.06)' : 'rgba(255,255,255,0.03)',
                  border: '1px solid rgba(255,255,255,0.07)',
                  borderRadius: 14,
                }}
              >
                <div style={{ display: 'flex', alignItems: 'center', gap: 8 }}>
                  <div
                    style={{
                      width: 26,
                      height: 26,
                      borderRadius: 8,
                      background: 'rgba(255,255,255,0.10)',
                      display: 'flex',
                      alignItems: 'center',
                      justifyContent: 'center',
                      flexShrink: 0,
                    }}
                  >
                    <SkyIcon type={row.sky} size={13} />
                  </div>
                  <span
                    style={{
                      fontFamily: "'Inter',sans-serif",
                      fontWeight: 600,
                      fontSize: 12,
                      color: '#FFF3EC',
                    }}
                  >
                    {row.label}
                  </span>
                </div>
                <div style={{ display: 'flex', justifyContent: 'flex-end' }}>
                  <TempBar temp={row.temp} />
                </div>
                <div
                  style={{
                    textAlign: 'right',
                    fontSize: 13,
                    fontFamily: "'Inter',sans-serif",
                    fontWeight: 700,
                    color: row.humidity > 80 ? '#FF8B3D' : 'rgba(255,243,236,0.90)',
                  }}
                >
                  {row.humidity}%
                </div>
                <div
                  style={{
                    textAlign: 'right',
                    fontSize: 13,
                    fontFamily: "'Inter',sans-serif",
                    fontWeight: 700,
                    color: 'rgba(255,243,236,0.80)',
                  }}
                >
                  {row.pressure}{' '}
                  <span style={{ fontSize: 9, color: 'rgba(255,243,236,0.35)' }}>mb</span>
                </div>
                <div
                  style={{
                    display: 'flex',
                    alignItems: 'center',
                    gap: 4,
                    justifyContent: 'flex-end',
                    fontSize: 13,
                    fontFamily: "'Inter',sans-serif",
                    fontWeight: 700,
                    color: row.wind > 4 ? '#FF8B3D' : 'rgba(255,243,236,0.90)',
                  }}
                >
                  {row.wind}{' '}
                  <span style={{ fontSize: 9, color: 'rgba(255,243,236,0.35)' }}>m/s</span>
                </div>
              </div>
            ))}
          </div>
          {secondary.length > 0 && (
            <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap', marginTop: 12 }}>
              {secondary.map((item, idx) => (
                <div
                  key={idx}
                  style={{
                    display: 'flex',
                    flexDirection: 'column',
                    alignItems: 'flex-start',
                    gap: 4,
                    background: `${accentColor}0D`,
                    border: `1px solid ${accentColor}1A`,
                    borderRadius: 10,
                    padding: '6px 12px',
                    fontFamily: "'Inter', sans-serif",
                    fontSize: 12,
                  }}
                >
                  <span style={{ color: 'rgba(224,232,232,0.5)' }}>{item.key}:</span>
                  {renderValueText(item.value)}
                </div>
              ))}
            </div>
          )}
        </div>
      );
    }
  }

  if (details.length === 0) {
    return (
      <div style={{ color: 'rgba(255,255,255,0.4)', fontSize: 12 }}>
        No response details stored.
      </div>
    );
  }

  const primary = details.find((d) => d.isPrimary);

  return (
    <div style={{ display: 'flex', flexDirection: 'column', gap: 12 }}>
      {primary && (
        <div style={{ display: 'flex', flexDirection: 'column', gap: 4 }}>
          <span
            style={{
              fontSize: 10,
              fontWeight: 700,
              color: 'rgba(224,232,232,0.4)',
              letterSpacing: '0.5px',
              textTransform: 'uppercase',
            }}
          >
            {primary.key}
          </span>
          <span style={{ fontSize: 32, fontWeight: 800, color: accentColor, lineHeight: 1 }}>
            {primary.value}
            {primary.unit ? (
              <span
                style={{
                  fontSize: 16,
                  fontWeight: 500,
                  color: 'rgba(255,255,255,0.6)',
                  marginLeft: 6,
                }}
              >
                {primary.unit}
              </span>
            ) : null}
          </span>
        </div>
      )}
      {secondary.length > 0 && (
        <div style={{ display: 'flex', gap: 8, flexWrap: 'wrap', marginTop: 4 }}>
          {secondary.map((item, idx) => (
            <div
              key={idx}
              style={{
                display: 'flex',
                flexDirection: 'column',
                alignItems: 'flex-start',
                gap: 4,
                background: `${accentColor}0D`,
                border: `1px solid ${accentColor}1A`,
                borderRadius: 10,
                padding: '6px 12px',
                fontFamily: "'Inter', sans-serif",
                fontSize: 12,
              }}
            >
              <span style={{ color: 'rgba(224,232,232,0.5)' }}>{item.key}:</span>
              {renderValueText(item.value)}
            </div>
          ))}
        </div>
      )}
    </div>
  );
}

const PALETTE = {
  agriculture: {
    border: 'rgba(110,200,74,0.25)',
    accent: '#6EC84A',
    muted: 'rgba(224,232,232,0.55)',
  },
  aquaculture: {
    border: 'rgba(122,210,210,0.35)',
    accent: '#7AD2D2',
    muted: 'rgba(224,240,240,0.55)',
  },
  weather: { border: 'rgba(255,117,11,0.35)', accent: '#FF750B', muted: 'rgba(255,248,240,0.55)' },
  energy: { border: 'rgba(188,154,126,0.4)', accent: '#BC9A7E', muted: 'rgba(240,236,232,0.55)' },
} as const;

export type ModuleHistoryDomain = keyof typeof PALETTE;

interface ModulePredictionHistoryPanelProps {
  domain: ModuleHistoryDomain;
  title?: string;
  loadPage: (page: number, pageSize: number) => Promise<PaginatedHistory<PredictionHistoryRow>>;
  /** Increment after a successful predict to refetch page 1 */
  refreshToken?: number;
  modelId?: string;
}

export function ModulePredictionHistoryPanel({
  domain,
  title = 'Your past runs',
  loadPage,
  refreshToken = 0,
  modelId,
}: ModulePredictionHistoryPanelProps) {
  // Auto-detect modelId from title if not explicitly passed
  let resolvedModelId = modelId;
  if (!resolvedModelId && title) {
    const tLower = title.toLowerCase();
    if (tLower.includes('yield')) resolvedModelId = 'crop-yield';
    else if (tLower.includes('recommendation')) resolvedModelId = 'crop-recommendation';
    else if (tLower.includes('fertilizer')) resolvedModelId = 'fertilizer';
    else if (tLower.includes('irrigation')) resolvedModelId = 'irrigation-type';
    else if (tLower.includes('ripeness')) resolvedModelId = 'fruits-ripeness';
    else if (tLower.includes('fruit') && tLower.includes('type')) resolvedModelId = 'fruits-type';
    else if (tLower.includes('crop') && tLower.includes('disease'))
      resolvedModelId = 'crop-disease';
    else if (tLower.includes('shrimp') && tLower.includes('disease'))
      resolvedModelId = 'shrimp-disease';
    else if (tLower.includes('fish') && tLower.includes('disease'))
      resolvedModelId = 'fish-disease';
    else if (tLower.includes('shrimp') && tLower.includes('stock'))
      resolvedModelId = 'shrimp-stock';
    else if (tLower.includes('fish') && tLower.includes('stock')) resolvedModelId = 'fish-stock';
    else if (tLower.includes('fish') && tLower.includes('type')) resolvedModelId = 'fish-type';
    else if (tLower.includes('fish') && tLower.includes('growth')) resolvedModelId = 'fish-growth';
    else if (tLower.includes('water') && tLower.includes('quality'))
      resolvedModelId = 'water-quality';
    else if (tLower.includes('solar') && tLower.includes('forecast'))
      resolvedModelId = 'solar-forecast';
    else if (tLower.includes('energy') && tLower.includes('consumption'))
      resolvedModelId = 'energy-consumption';
    else if (tLower.includes('short') && tLower.includes('term'))
      resolvedModelId = 'short-term-prediction';
    else if (tLower.includes('rainfall') || tLower.includes('precipitation'))
      resolvedModelId = 'rainfall-intensity';
    else if (tLower.includes('drought')) resolvedModelId = 'drought-risk-index';
    else if (tLower.includes('flood')) resolvedModelId = 'flood-probability';
  }

  const c = PALETTE[domain];
  const [open, setOpen] = useState(true);
  const [loading, setLoading] = useState(true);
  const [error, setError] = useState<string | null>(null);
  const [page, setPage] = useState(1);
  const [pageSize] = useState(8);
  const [total, setTotal] = useState(0);
  const [items, setItems] = useState<PredictionHistoryRow[]>([]);
  const [expanded, setExpanded] = useState<number | null>(null);

  const fetchData = useCallback(async () => {
    setLoading(true);
    setError(null);
    try {
      const res = await loadPage(page, pageSize);
      setItems(res.items);
      setTotal(res.totalCount);
    } catch (e: unknown) {
      setError(e instanceof Error ? e.message : 'Could not load history.');
      setItems([]);
    } finally {
      setLoading(false);
    }
  }, [loadPage, page, pageSize]);

  useEffect(() => {
    void fetchData();
  }, [fetchData, refreshToken]);

  return (
    <div
      style={{
        marginTop: 28,
        borderRadius: 18,
        border: `1px solid ${c.border}`,
        background: 'rgba(0,0,0,0.18)',
        overflow: 'hidden',
      }}
    >
      <button
        type="button"
        onClick={() => setOpen((v) => !v)}
        style={{
          width: '100%',
          display: 'flex',
          alignItems: 'center',
          gap: 10,
          padding: '14px 18px',
          background: 'rgba(255,255,255,0.04)',
          border: 'none',
          cursor: 'pointer',
          color: '#E8F0E9',
        }}
      >
        <History size={18} style={{ color: c.accent, flexShrink: 0 }} />
        <span
          style={{
            fontFamily: "'Inter',sans-serif",
            fontWeight: 700,
            fontSize: 13,
            flex: 1,
            textAlign: 'start',
          }}
        >
          {title}
        </span>
        {total > 0 ? (
          <span style={{ fontFamily: "'Inter',sans-serif", fontSize: 11, color: c.muted }}>
            {total} total
          </span>
        ) : null}
        {open ? <ChevronDown size={18} /> : <ChevronRight size={18} />}
      </button>

      {open ? (
        <div style={{ padding: '12px 16px 18px' }}>
          {loading ? (
            <div className="flex items-center gap-2" style={{ color: c.muted, fontSize: 13 }}>
              <Loader2 className="animate-spin" size={16} /> Loading history…
            </div>
          ) : error ? (
            <p
              style={{
                margin: 0,
                color: '#F87171',
                fontSize: 13,
                fontFamily: "'Inter',sans-serif",
              }}
            >
              {error}
            </p>
          ) : items.length === 0 ? (
            <p
              style={{ margin: 0, color: c.muted, fontSize: 13, fontFamily: "'Inter',sans-serif" }}
            >
              No saved predictions yet. Run the model above — each result is stored on your account.
            </p>
          ) : (
            <ul
              style={{
                listStyle: 'none',
                margin: 0,
                padding: 0,
                display: 'flex',
                flexDirection: 'column',
                gap: 10,
              }}
            >
              {items.map((row) => {
                const isEx = expanded === row.id;
                const req = requestPayload(row);
                const thumbSrc = resolveBackendAssetUrl(row.imageUrl);
                return (
                  <li
                    key={row.id}
                    style={{
                      borderRadius: 12,
                      border: `1px solid ${c.border}`,
                      background: 'rgba(255,255,255,0.03)',
                      overflow: 'hidden',
                    }}
                  >
                    <button
                      type="button"
                      onClick={() => setExpanded(isEx ? null : row.id)}
                      style={{
                        width: '100%',
                        display: 'flex',
                        alignItems: 'center',
                        gap: 10,
                        padding: '10px 12px',
                        background: 'transparent',
                        border: 'none',
                        cursor: 'pointer',
                        color: '#E8F0E9',
                        textAlign: 'left',
                      }}
                    >
                      <span
                        style={{
                          fontFamily: "'JetBrains Mono',monospace",
                          fontSize: 11,
                          color: c.accent,
                        }}
                      >
                        #{row.id}
                      </span>
                      <span style={{ fontFamily: "'Inter',sans-serif", fontSize: 12, flex: 1 }}>
                        {formatDateTime(row.createdAt)}
                      </span>
                      {isEx ? <ChevronDown size={16} /> : <ChevronRight size={16} />}
                    </button>
                    {isEx ? (
                      <div
                        style={{
                          padding: '0 12px 12px',
                          display: 'flex',
                          flexDirection: 'column',
                          gap: 12,
                        }}
                      >
                        {thumbSrc ? (
                          <div
                            style={{
                              width: '100%',
                              maxWidth: 280,
                              aspectRatio: '4/3',
                              borderRadius: 8,
                              overflow: 'hidden',
                              background: 'rgba(0,0,0,0.35)',
                            }}
                          >
                            {/* eslint-disable-next-line @next/next/no-img-element */}
                            <img
                              src={thumbSrc}
                              alt=""
                              style={{
                                width: '100%',
                                height: '100%',
                                objectFit: 'cover',
                                display: 'block',
                              }}
                              loading="lazy"
                            />
                          </div>
                        ) : null}
                        {!thumbSrc && (
                          <div>
                            <div
                              style={{
                                fontSize: 10,
                                fontWeight: 700,
                                letterSpacing: 0.06,
                                color: c.accent,
                                marginBottom: 6,
                                textTransform: 'uppercase',
                              }}
                            >
                              Your input
                            </div>
                            <div
                              style={{
                                padding: 12,
                                borderRadius: 10,
                                background: 'rgba(0,0,0,0.22)',
                                border: `1px solid ${c.border}`,
                              }}
                            >
                              {renderFormattedInput(
                                req,
                                c.accent,
                                Boolean(thumbSrc),
                                resolvedModelId,
                              )}
                            </div>
                          </div>
                        )}
                        <div>
                          <div
                            style={{
                              fontSize: 10,
                              fontWeight: 700,
                              letterSpacing: 0.06,
                              color: c.accent,
                              marginBottom: 6,
                              textTransform: 'uppercase',
                            }}
                          >
                            Model response
                          </div>
                          <div
                            style={{
                              padding: 12,
                              borderRadius: 10,
                              background: 'rgba(0,0,0,0.22)',
                              border: `1px solid ${c.border}`,
                            }}
                          >
                            {renderFormattedResponse(
                              row.aiResultJson,
                              c.accent,
                              resolvedModelId,
                              requestPayload(row),
                            )}
                          </div>
                        </div>
                        {row.llmEnhancement ? (
                          <div>
                            <div
                              style={{
                                fontSize: 10,
                                fontWeight: 700,
                                letterSpacing: 0.06,
                                color: c.accent,
                                marginBottom: 6,
                                textTransform: 'uppercase',
                              }}
                            >
                              LLM summary
                            </div>
                            <div
                              style={{
                                padding: 12,
                                borderRadius: 10,
                                background: 'rgba(255,255,255,0.06)',
                                fontSize: 12,
                                lineHeight: 1.6,
                                color: 'rgba(232,240,233,0.92)',
                              }}
                            >
                              <SimpleMarkdownBlock markdown={row.llmEnhancement} />
                            </div>
                          </div>
                        ) : null}
                      </div>
                    ) : null}
                  </li>
                );
              })}
            </ul>
          )}

          {!loading && total > pageSize ? (
            <div style={{ display: 'flex', justifyContent: 'center', gap: 12, marginTop: 14 }}>
              <button
                type="button"
                disabled={page <= 1}
                onClick={() => setPage((p) => Math.max(1, p - 1))}
                style={{
                  padding: '6px 14px',
                  borderRadius: 8,
                  border: `1px solid ${c.border}`,
                  background: 'transparent',
                  color: '#E8F0E9',
                  cursor: page <= 1 ? 'not-allowed' : 'pointer',
                  opacity: page <= 1 ? 0.4 : 1,
                  fontSize: 12,
                }}
              >
                Previous
              </button>
              <button
                type="button"
                disabled={page * pageSize >= total}
                onClick={() => setPage((p) => p + 1)}
                style={{
                  padding: '6px 14px',
                  borderRadius: 8,
                  border: `1px solid ${c.border}`,
                  background: 'transparent',
                  color: '#E8F0E9',
                  cursor: page * pageSize >= total ? 'not-allowed' : 'pointer',
                  opacity: page * pageSize >= total ? 0.4 : 1,
                  fontSize: 12,
                }}
              >
                Next
              </button>
            </div>
          ) : null}
        </div>
      ) : null}
    </div>
  );
}
