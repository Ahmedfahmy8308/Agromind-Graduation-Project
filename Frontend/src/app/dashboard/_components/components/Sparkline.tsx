/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
interface SparklineProps {
  data: number[];
  accent: string;
  width?: number;
  height?: number;
}

export function Sparkline({ data, accent, width = 120, height = 40 }: SparklineProps) {
  const max = Math.max(...data);
  const min = Math.min(...data);
  const range = max - min || 1;
  const pad = 4;
  const w = width - pad * 2;
  const h = height - pad * 2;
  const pts = data
    .map((v, i) => {
      const x = pad + (i / (data.length - 1)) * w;
      const y = pad + h - ((v - min) / range) * h;
      return `${x},${y}`;
    })
    .join(' ');
  const last = pts.split(' ').pop()!.split(',');

  return (
    <svg width={width} height={height} viewBox={`0 0 ${width} ${height}`} fill="none">
      <defs>
        <linearGradient id={`sg-${accent.replace('#', '')}`} x1="0" y1="0" x2="0" y2="1">
          <stop offset="0%" stopColor={accent} stopOpacity="0.3" />
          <stop offset="100%" stopColor={accent} stopOpacity="0" />
        </linearGradient>
      </defs>
      <path
        d={`M${pad},${height - pad} L${pts.split(' ').join(' L')} L${width - pad},${
          height - pad
        } Z`}
        fill={`url(#sg-${accent.replace('#', '')})`}
      />
      <polyline
        points={pts}
        stroke={accent}
        strokeWidth="2"
        strokeLinecap="round"
        strokeLinejoin="round"
        fill="none"
      />
      <circle cx={parseFloat(last[0])} cy={parseFloat(last[1])} r="3" fill={accent} />
    </svg>
  );
}
