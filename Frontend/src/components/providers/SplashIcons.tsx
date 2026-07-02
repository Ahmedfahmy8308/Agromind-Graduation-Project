/**
 * Copyright (c) 2025-2026 Agromind Team - Faculty of Computers and Information, Kafrelsheikh University
 *
 * Ahmed Fahmy, Mohamed Samy, Mohamed Mohsen, Malak Alsyed, Marwa Eldeeb
 */
export function TractorIcon() {
  return (
    <svg width="30" height="30" viewBox="0 0 30 30" fill="none">
      <circle cx="9" cy="21" r="4.5" stroke="#4ADE80" strokeWidth="1.6" fill="none" />
      <circle cx="9" cy="21" r="1.5" fill="#4ADE80" />
      <circle cx="21.5" cy="22" r="3" stroke="#4ADE80" strokeWidth="1.6" fill="none" />
      <circle cx="21.5" cy="22" r="1" fill="#4ADE80" />
      <path
        d="M13.5 21H18.5M9 21V16.5L13.5 14H21L23 17.5V19M4.5 21H5.5M13.5 14V10.5H18L20.5 14"
        stroke="#4ADE80"
        strokeWidth="1.5"
        strokeLinecap="round"
        strokeLinejoin="round"
      />
      <path
        d="M13.5 14L15 10H18.5L20.5 14H13.5Z"
        stroke="#4ADE80"
        strokeWidth="1.2"
        strokeLinejoin="round"
        fill="none"
      />
    </svg>
  );
}

export function TemperatureIcon() {
  return (
    <svg width="30" height="30" viewBox="0 0 30 30" fill="none">
      <circle
        cx="15"
        cy="13"
        r="4"
        stroke="#F59E0B"
        strokeWidth="1.5"
        fill="rgba(251,191,36,0.15)"
      />
      {[
        ['15', '5', '15', '7.5'],
        ['15', '18.5', '15', '21'],
        ['7', '13', '9.5', '13'],
        ['20.5', '13', '23', '13'],
      ].map(([x1, y1, x2, y2], i) => (
        <line
          key={i}
          x1={x1}
          y1={y1}
          x2={x2}
          y2={y2}
          stroke="#F59E0B"
          strokeWidth="1.5"
          strokeLinecap="round"
        />
      ))}
      {[
        ['9.22', '7.22', '11', '9'],
        ['19', '17', '20.78', '18.78'],
        ['20.78', '7.22', '19', '9'],
        ['11', '17', '9.22', '18.78'],
      ].map(([x1, y1, x2, y2], i) => (
        <line
          key={i}
          x1={x1}
          y1={y1}
          x2={x2}
          y2={y2}
          stroke="#F59E0B"
          strokeWidth="1.5"
          strokeLinecap="round"
        />
      ))}
      <rect
        x="18"
        y="17"
        width="5"
        height="10"
        rx="2.5"
        stroke="#F59E0B"
        strokeWidth="1.2"
        fill="none"
      />
      <rect x="19.5" y="18" width="2" height="6" rx="1" fill="rgba(251,191,36,0.4)" />
      <circle cx="20.5" cy="24.5" r="1.5" fill="#F59E0B" opacity="0.8" />
    </svg>
  );
}

export function WaterWavesIcon() {
  const waves = [
    {
      d: 'M4 11C6 9 8 9 10 11C12 13 14 13 16 11C18 9 20 9 22 11C24 13 26 13 28 11',
      sw: '1.6',
      op: '1',
    },
    {
      d: 'M4 16C6 14 8 14 10 16C12 18 14 18 16 16C18 14 20 14 22 16C24 18 26 18 28 16',
      sw: '1.6',
      op: '1',
    },
    {
      d: 'M4 21C6 19 8 19 10 21C12 23 14 23 16 21C18 19 20 19 22 21C24 23 26 23 28 21',
      sw: '1.4',
      op: '0.6',
    },
  ];
  return (
    <svg width="30" height="30" viewBox="0 0 30 30" fill="none">
      {waves.map(({ d, sw, op }, i) => (
        <path
          key={i}
          d={d}
          stroke="#2DD4BF"
          strokeWidth={sw}
          strokeLinecap="round"
          strokeOpacity={op}
          fill="none"
        />
      ))}
    </svg>
  );
}

export function ThunderboltIcon() {
  return (
    <svg width="30" height="30" viewBox="0 0 30 30" fill="none">
      <path
        d="M17 4L7 17H14L13 26L23 13H16L17 4Z"
        stroke="#FB923C"
        strokeWidth="1.6"
        strokeLinejoin="round"
        fill="rgba(251,146,60,0.15)"
      />
    </svg>
  );
}
