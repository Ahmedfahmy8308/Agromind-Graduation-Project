/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
'use client';

import { createElement, Fragment, useMemo, type ReactNode } from 'react';

function inlineBold(text: string, baseKey: string): ReactNode[] {
  const parts = text.split(/(\*\*[^*]+\*\*)/g);
  return parts.map((part, idx) => {
    const m = /^\*\*([^*]+)\*\*$/.exec(part);
    if (m) {
      return (
        <strong key={`${baseKey}-b-${idx}`} style={{ fontWeight: 700, color: 'inherit' }}>
          {m[1]}
        </strong>
      );
    }
    return <Fragment key={`${baseKey}-t-${idx}`}>{part}</Fragment>;
  });
}

function parseMarkdown(markdown: string): ReactNode[] {
  const lines = markdown.replace(/\r\n/g, '\n').split('\n');
  const out: ReactNode[] = [];
  let block = 0;
  let i = 0;

  while (i < lines.length) {
    const line = lines[i];
    if (line.trim() === '') {
      i++;
      continue;
    }

    const heading = /^(#{1,6})\s+(.*)$/.exec(line);
    if (heading) {
      const level = Math.min(6, Math.max(2, heading[1].length));
      const tag = `h${level}` as 'h2' | 'h3' | 'h4' | 'h5' | 'h6';
      const fontSize = level <= 2 ? 15 : level === 3 ? 14 : 13;
      const bk = block++;
      out.push(
        createElement(
          tag,
          {
            key: `blk-${bk}`,
            style: {
              margin: '12px 0 8px',
              fontWeight: 700,
              fontSize,
              lineHeight: 1.35,
              color: 'inherit',
            },
          },
          inlineBold(heading[2].trim(), `h-${bk}`),
        ),
      );
      i++;
      continue;
    }

    // Unordered Lists (-, *, +)
    if (/^\s*[-*+]\s+/.test(line)) {
      const items: string[] = [];
      while (i < lines.length && /^\s*[-*+]\s+/.test(lines[i])) {
        items.push(lines[i].replace(/^\s*[-*+]\s+/, ''));
        i++;
      }
      const lb = block++;
      out.push(
        <ul
          key={`blk-${lb}`}
          style={{
            margin: '8px 0 12px',
            paddingInlineStart: 20,
            listStyleType: 'disc',
          }}
        >
          {items.map((item, idx) => (
            <li key={idx} style={{ marginBottom: 6 }}>
              {inlineBold(item, `li-${lb}-${idx}`)}
            </li>
          ))}
        </ul>,
      );
      continue;
    }

    // Ordered Lists (1., 2., etc.)
    if (/^\s*\d+\.\s+/.test(line)) {
      const items: string[] = [];
      while (i < lines.length && /^\s*\d+\.\s+/.test(lines[i])) {
        items.push(lines[i].replace(/^\s*\d+\.\s+/, ''));
        i++;
      }
      const lb = block++;
      out.push(
        <ol
          key={`blk-${lb}`}
          style={{
            margin: '8px 0 12px',
            paddingInlineStart: 20,
            listStyleType: 'decimal',
          }}
        >
          {items.map((item, idx) => (
            <li key={idx} style={{ marginBottom: 6 }}>
              {inlineBold(item, `ol-${lb}-${idx}`)}
            </li>
          ))}
        </ol>,
      );
      continue;
    }

    // Tables
    if (/^\s*\|/.test(line)) {
      const rows: string[][] = [];
      let alignments: ('left' | 'center' | 'right' | undefined)[] = [];
      let hasSeparator = false;

      while (i < lines.length && /^\s*\|/.test(lines[i])) {
        const rowText = lines[i].trim();
        const cells = rowText.split('|').map((c) => c.trim());
        if (cells[0] === '') cells.shift();
        if (cells[cells.length - 1] === '') cells.pop();

        const isSep = cells.every((c) => /^:?-+:?$/.test(c));
        if (isSep) {
          hasSeparator = true;
          alignments = cells.map((c) => {
            const start = c.startsWith(':');
            const end = c.endsWith(':');
            if (start && end) return 'center';
            if (end) return 'right';
            if (start) return 'left';
            return undefined;
          });
        } else {
          rows.push(cells);
        }
        i++;
      }

      if (rows.length > 0) {
        const tb = block++;
        const hasHeader = hasSeparator && rows.length > 0;
        const headerRow = hasHeader ? rows[0] : null;
        const bodyRows = hasHeader ? rows.slice(1) : rows;

        out.push(
          <div
            key={`blk-${tb}`}
            style={{ overflowX: 'auto', margin: '12px 0 16px', maxWidth: '100%' }}
          >
            <table
              style={{
                width: '100%',
                borderCollapse: 'collapse',
                fontSize: 12,
                lineHeight: '18px',
                textAlign: 'start',
              }}
            >
              {headerRow && (
                <thead>
                  <tr
                    style={{
                      borderBottom: '2px solid rgba(128,128,128,0.2)',
                      background: 'rgba(128,128,128,0.08)',
                    }}
                  >
                    {headerRow.map((cell, idx) => (
                      <th
                        key={idx}
                        style={{
                          padding: '10px 12px',
                          fontWeight: 700,
                          textAlign: alignments[idx] || 'start',
                          border: '1px solid rgba(128,128,128,0.15)',
                        }}
                      >
                        {inlineBold(cell, `th-${tb}-${idx}`)}
                      </th>
                    ))}
                  </tr>
                </thead>
              )}
              <tbody>
                {bodyRows.map((row, rIdx) => (
                  <tr
                    key={rIdx}
                    style={{
                      borderBottom: '1px solid rgba(128,128,128,0.15)',
                      background: rIdx % 2 === 0 ? 'transparent' : 'rgba(128,128,128,0.03)',
                    }}
                  >
                    {row.map((cell, idx) => (
                      <td
                        key={idx}
                        style={{
                          padding: '8px 12px',
                          textAlign: alignments[idx] || 'start',
                          border: '1px solid rgba(128,128,128,0.15)',
                        }}
                      >
                        {inlineBold(cell, `td-${tb}-${rIdx}-${idx}`)}
                      </td>
                    ))}
                  </tr>
                ))}
              </tbody>
            </table>
          </div>,
        );
        continue;
      }
    }

    const para: string[] = [line];
    i++;
    while (i < lines.length) {
      const L = lines[i];
      if (L.trim() === '') break;
      if (/^(#{1,6})\s+/.test(L)) break;
      if (/^\s*[-*+]\s+/.test(L)) break;
      if (/^\s*\d+\.\s+/.test(L)) break;
      if (/^\s*\|/.test(L)) break;
      para.push(L);
      i++;
    }
    const pb = block++;
    out.push(
      <p key={`blk-${pb}`} style={{ margin: '0 0 12px', lineHeight: 1.65 }}>
        {para.map((pl, pi) => (
          <Fragment key={pi}>
            {pi > 0 ? <br /> : null}
            {inlineBold(pl, `p-${pb}-${pi}`)}
          </Fragment>
        ))}
      </p>,
    );
  }

  return out;
}

interface SimpleMarkdownBlockProps {
  markdown: string;
  className?: string;
}

export function SimpleMarkdownBlock({ markdown, className }: SimpleMarkdownBlockProps) {
  const nodes = useMemo(() => parseMarkdown(markdown.trim()), [markdown]);
  return (
    <div
      dir="auto"
      className={className}
      style={{
        fontSize: 13,
        lineHeight: 1.65,
        color: 'inherit',
        wordBreak: 'break-word',
      }}
    >
      {nodes}
    </div>
  );
}
