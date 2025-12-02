# Recruva AI - Frontend

A complete frontend implementation for a Hiring Management System with Admin and Recruiter dashboards.

## Features

- Authentication (Login, Signup, Forgot Password, Email Verification)
- Role-Based Access Control (Admin/Recruiter)
- Admin Dashboard
  - Recruiter Management
  - Subscription Management
  - Analytics
- Recruiter Dashboard
  - Job Posting
  - Job List Management
  - Candidate Management
  - Candidate Scoring (form_score, voice_score, total_score)
  - AI Summary Placeholder
  - Manual Override
  - Export Functionality (CSV/PDF)
- Multi-language Support (EN/TH)
- Consent & Privacy Modal
- Responsive Design
- Mock APIs for:
  - Job Posting to LinkedIn/Seek
  - Analytics
  - Candidate Scoring
  - Stripe Subscription

## Tech Stack

- Next.js 14 (App Router)
- TypeScript
- Tailwind CSS
- Shadcn UI
- i18next (Internationalization)
- Recharts (Data Visualization)
- jsPDF & xlsx (Export Functionality)

## Project Structure

```
src/
├── app/                    # Next.js app directory
│   ├── (auth)/            # Authentication pages
│   ├── admin/             # Admin dashboard
│   └── recruiter/         # Recruiter dashboard
├── components/            # Reusable components
├── contexts/              # React contexts
├── lib/                   # Utility functions and services
└── types/                 # TypeScript types
```

## Getting Started

1. Install dependencies:
   ```bash
   npm install
   ```

2. Run the development server:
   ```bash
   npm run dev
   ```

3. Open [http://localhost:3000](http://localhost:3000) in your browser

## Authentication

- Admin: admin@example.com / any password
- Recruiter: recruiter@example.com / any password

## Deployment

This application is ready for deployment to any platform that supports Next.js, such as Vercel, Netlify, or a custom Node.js server.

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## License

This project is licensed under the MIT License.