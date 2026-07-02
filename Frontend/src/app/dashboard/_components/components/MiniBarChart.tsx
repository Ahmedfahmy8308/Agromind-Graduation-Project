/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
interface MiniBarChartProps {
  data: number[];
  accent: string;
}

export function MiniBarChart({ data, accent }: MiniBarChartProps) {
  const max = Math.max(1, ...data);
  return (
    <div className="flex items-end gap-1 h-12">
      {data.map((v, i) => (
        <div
          key={i}
          style={{
            flex: 1,
            height: `${(v / max) * 100}%`,
            background: `${accent}${i === data.length - 1 ? 'FF' : '55'}`,
            borderRadius: '4px 4px 0 0',
            minHeight: 4,
            transition: 'height 0.6s ease',
          }}
        />
      ))}
    </div>
  );
}
