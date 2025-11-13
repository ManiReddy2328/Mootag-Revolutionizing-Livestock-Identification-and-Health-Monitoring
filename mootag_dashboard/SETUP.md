# MooTag Dashboard Setup Guide

## Prerequisites
- Node.js (version 14 or higher)
- npm (comes with Node.js)

## Setup Instructions

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Configure Supabase:**
   - Open `src/lib/supabase.js`
   - Replace the placeholder values with your actual Supabase project credentials:
     - `YOUR_SUPABASE_URL`
     - `YOUR_SUPABASE_ANON_KEY`

3. **Run the application:**
   ```bash
   npm start
   ```

4. **Open your browser:**
   - Navigate to `http://localhost:3000`

## Project Structure
- `src/components/` - React components
- `src/lib/` - Configuration files (Supabase)
- `src/schema/` - Database schema files
- `public/` - Static assets

## Notes
- Make sure your Supabase project has the necessary tables set up
- Check the `src/schema/setup_all_cows.sql` file for database setup instructions
