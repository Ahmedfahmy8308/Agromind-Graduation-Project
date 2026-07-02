import { Suspense } from 'react';
import DashboardLayout from './_components/DashboardLayout';

export default function DashboardPage() {
  return (
    <Suspense fallback={null}>
      <DashboardLayout />
    </Suspense>
  );
}
