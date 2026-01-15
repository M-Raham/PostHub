'use client';

import { useEffect } from 'react';
import { useRouter } from 'next/navigation';
import { useAuthStore } from '@/lib/store/auth-store';
import { Sidebar } from '@/components/dashboard/sidebar';
import { Alert, AlertDescription, AlertTitle } from '@/components/ui/alert';
import { authAPI } from '@/lib/api-services';

export default function DashboardLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  const router = useRouter();
  const { user, isAuthenticated, setAuth } = useAuthStore();

  useEffect(() => {
    const checkAuth = async () => {
      // Only redirect if there's no token in localStorage
      if (typeof window !== 'undefined' && !localStorage.getItem('token')) {
        router.push('/login');
        return;
      }

      // If we have a token but no user data, try to fetch it
      if (isAuthenticated && !user) {
        try {
          const response = await authAPI.me();
          setAuth(response.user, localStorage.getItem('token') || '');
        } catch (error: any) {
          // Only redirect on 401 (unauthorized), not on network errors
          if (error.response?.status === 401) {
            router.push('/login');
          }
        }
      }
    };

    checkAuth();
  }, [isAuthenticated, user, router, setAuth]);

  // Show loading state while checking authentication
  if (!isAuthenticated || !user) {
    return (
      <div className="flex items-center justify-center min-h-screen">
        <div className="text-center">
          <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-gray-900 mx-auto mb-4"></div>
          <p className="text-gray-600">Loading...</p>
        </div>
      </div>
    );
  }

  return (
    <div className="flex h-screen">
      <Sidebar />
      <main className="flex-1 overflow-y-auto">
        {!user.email_verified && (
          <Alert className="m-4 max-w-4xl border-yellow-500 bg-yellow-50">
            <AlertTitle>Email Not Verified</AlertTitle>
            <AlertDescription>
              Please verify your email address to access all features.
            </AlertDescription>
          </Alert>
        )}
        <div className="p-6 min-w-0">{children}</div>
      </main>
    </div>
  );
}
