/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
interface BarChartProps {
  labels: string[];
  datasets: { label: string; data: number[]; accent: string }[];
  height?: number;
}

export function BarChart({ labels, datasets, height = 180 }: BarChartProps) {
  const allVals = datasets.flatMap((d) => d.data);
  const max = Math.max(1, ...allVals) * 1.15;
  const groupW = 100 / labels.length;
  const barW = (groupW * 0.7) / datasets.length;
  const gap = barW * 0.2;

  return (
    <div style={{ width: '100%', overflowX: 'auto' }}>
      <svg
        viewBox={`0 0 100 ${height}`}
        preserveAspectRatio="none"
        style={{ width: '100%', height }}
      >
        {[0, 0.25, 0.5, 0.75, 1].map((pct) => (
          <line
            key={pct}
            x1="0"
            y1={(1 - pct) * (height - 20)}
            x2="100"
            y2={(1 - pct) * (height - 20)}
            stroke="rgba(255,255,255,0.08)"
            strokeWidth="0.3"
          />
        ))}
        {labels.map((_, gi) => {
          const groupStart = gi * groupW + groupW * 0.15;
          return datasets.map((ds, di) => {
            const x = groupStart + di * (barW + gap);
            const barH = (ds.data[gi] / max) * (height - 20);
            return (
              <rect
                key={`${gi}-${di}`}
                x={x}
                y={height - 20 - barH}
                width={barW}
                height={barH}
                rx="0.8"
                fill={ds.accent}
                opacity="0.85"
              />
            );
          });
        })}
        {labels.map((lbl, i) => (
          <text
            key={i}
            x={i * groupW + groupW / 2}
            y={height - 4}
            textAnchor="middle"
            fontSize="4"
            fill="#94A3A0"
            fontFamily="Inter, sans-serif"
          >
            {lbl}
          </text>
        ))}
      </svg>
    </div>
  );
}
