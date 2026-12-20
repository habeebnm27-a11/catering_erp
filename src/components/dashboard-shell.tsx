"use client";

interface KPICardProps {
  title: string;
  value: string;
  subtitle?: string;
  isDemo?: boolean;
}

function KPICard({ title, value, subtitle, isDemo = false }: KPICardProps) {
  return (
    &lt;div className="bg-white rounded-lg shadow p-6"&gt;
      &lt;div className="flex items-center justify-between"&gt;
        &lt;h3 className="text-sm font-medium text-gray-500"&gt;{title}&lt;/h3&gt;
        {isDemo && (
          &lt;span className="inline-flex items-center px-2 py-1 rounded-full text-xs font-medium bg-yellow-100 text-yellow-800"&gt;
            DEMO
          &lt;/span&gt;
        )}
      &lt;/div&gt;
      &lt;p className="mt-2 text-3xl font-semibold text-gray-900"&gt;{value}&lt;/p&gt;
      {subtitle && &lt;p className="mt-1 text-sm text-gray-500"&gt;{subtitle}&lt;/p&gt;}
    &lt;/div&gt;
  );
}

export default function DashboardShell() {
  return (
    &lt;div className="min-h-screen bg-gray-50"&gt;
      {/* Header */}
      &lt;header className="bg-white shadow"&gt;
        &lt;div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8"&gt;
          &lt;div className="flex justify-between items-center h-16"&gt;
            &lt;div className="flex items-center"&gt;
              &lt;h1 className="text-2xl font-bold text-gray-900"&gt;Catering ERP&lt;/h1&gt;
              &lt;span className="ml-3 px-2 py-1 text-xs font-medium bg-blue-100 text-blue-800 rounded"&gt;
                Phase 1
              &lt;/span&gt;
            &lt;/div&gt;
            &lt;div className="flex items-center space-x-4"&gt;
              &lt;span className="text-sm text-gray-500"&gt;
                FY: April–March | TZ: Asia/Kolkata | Currency: INR
              &lt;/span&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;/div&gt;
      &lt;/header&gt;

      {/* Main Content */}
      &lt;main className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8"&gt;
        {/* KPI Cards - All marked as DEMO */}
        &lt;div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6 mb-8"&gt;
          &lt;KPICard
            title="Total Revenue"
            value="₹12,45,000"
            subtitle="This month"
            isDemo
          /&gt;
          &lt;KPICard
            title="Active Orders"
            value="47"
            subtitle="Pending fulfillment"
            isDemo
          /&gt;
          &lt;KPICard
            title="Branches"
            value="3"
            subtitle="Active locations"
            isDemo
          /&gt;
          &lt;KPICard
            title="Team Members"
            value="28"
            subtitle="Across all branches"
            isDemo
          /&gt;
        &lt;/div&gt;

        {/* Secondary KPIs */}
        &lt;div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-8"&gt;
          &lt;KPICard
            title="Inventory Value"
            value="₹3,85,000"
            subtitle="Current stock"
            isDemo
          /&gt;
          &lt;KPICard
            title="Upcoming Events"
            value="12"
            subtitle="Next 30 days"
            isDemo
          /&gt;
          &lt;KPICard
            title="Customer Satisfaction"
            value="4.6/5"
            subtitle="Average rating"
            isDemo
          /&gt;
        &lt;/div&gt;

        {/* Demo Data Notice */}
        &lt;div className="bg-yellow-50 border border-yellow-200 rounded-lg p-4 mb-8"&gt;
          &lt;div className="flex"&gt;
            &lt;div className="flex-shrink-0"&gt;
              &lt;svg className="h-5 w-5 text-yellow-400" viewBox="0 0 20 20" fill="currentColor"&gt;
                &lt;path fillRule="evenodd" d="M8.257 3.099c.765-1.36 2.722-1.36 3.486 0l5.583 9.92c.75 1.334-.213 2.98-1.742 2.98H4.42c-1.53 0-2.493-1.646-1.743-2.98l5.58-9.92zM11 13a1 1 0 11-2 0 1 1 0 012 0zm-1-8a1 1 0 00-1 1v3a1 1 0 002 0V6a1 1 0 00-1-1z" clipRule="evenodd" /&gt;
              &lt;/svg&gt;
            &lt;/div&gt;
            &lt;div className="ml-3"&gt;
              &lt;h3 className="text-sm font-medium text-yellow-800"&gt;Demo Data Notice&lt;/h3&gt;
              &lt;div className="mt-2 text-sm text-yellow-700"&gt;
                &lt;p&gt;
                  All KPIs and metrics displayed on this dashboard are demo data for Phase 1.
                  Production data will be connected in Phase 2.
                &lt;/p&gt;
              &lt;/div&gt;
            &lt;/div&gt;
          &lt;/div&gt;
        &lt;/div&gt;

        {/* Quick Actions */}
        &lt;div className="bg-white rounded-lg shadow p-6"&gt;
          &lt;h2 className="text-lg font-semibold text-gray-900 mb-4"&gt;Quick Actions&lt;/h2&gt;
          &lt;div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4"&gt;
            &lt;button className="px-4 py-2 bg-brand-500 text-white rounded-md hover:bg-brand-600 transition-colors"&gt;
              New Order (Demo)
            &lt;/button&gt;
            &lt;button className="px-4 py-2 bg-brand-500 text-white rounded-md hover:bg-brand-600 transition-colors"&gt;
              Add Branch (Demo)
            &lt;/button&gt;
            &lt;button className="px-4 py-2 bg-brand-500 text-white rounded-md hover:bg-brand-600 transition-colors"&gt;
              Manage Team (Demo)
            &lt;/button&gt;
            &lt;button className="px-4 py-2 bg-brand-500 text-white rounded-md hover:bg-brand-600 transition-colors"&gt;
              View Reports (Demo)
            &lt;/button&gt;
          &lt;/div&gt;
        &lt;/div&gt;
      &lt;/main&gt;

      {/* Footer */}
      &lt;footer className="bg-white border-t mt-12"&gt;
        &lt;div className="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-4"&gt;
          &lt;p className="text-center text-sm text-gray-500"&gt;
            Catering ERP - Phase 1 Foundation | All data shown is demo data
          &lt;/p&gt;
        &lt;/div&gt;
      &lt;/footer&gt;
    &lt;/div&gt;
  );
}
