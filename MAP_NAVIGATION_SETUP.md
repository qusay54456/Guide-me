# GuideMe - Map Navigation & Admin Dashboard Setup Guide

## Overview

This document provides comprehensive instructions for setting up and testing the newly implemented map navigation and admin dashboard features for the GuideMe application.

## Features Implemented

### 1. Map Navigation with Google Maps Integration
- **Interactive Map View**: Displays user's current location and destination
- **Route Visualization**: Shows the complete route with polyline on the map
- **Turn-by-Turn Directions**: Provides step-by-step navigation instructions
- **Voice-Guided Navigation**: Arabic voice announcements for each navigation step
- **Automatic Step Progression**: Monitors user location and advances to next step automatically
- **Fallback Location**: Uses Amman, Jordan (31.9539, 35.9106) if GPS unavailable

### 2. Admin Dashboard
- **Admin Authentication**: Simple login system (username: admin, password: admin)
- **Statistics Dashboard**: Overview of all locations by category
- **Location Management**: Full CRUD operations for government locations
- **Category Filtering**: Filter locations by hospital, police, ministry, municipality
- **Search Functionality**: Search locations by name or address
- **Form Validation**: Ensures required fields are filled

### 3. Voice-Guided Navigation
- **Arabic Maneuver Translations**: 16+ navigation maneuvers translated to Arabic
- **Distance Announcements**: Speaks distance and duration for each step
- **Location Monitoring**: Checks user location every 5 seconds
- **Proximity Detection**: Advances to next step when within 50 meters

## Setup Instructions

### Prerequisites
1. Node.js (v14 or higher)
2. MongoDB (running locally or in Docker)
3. Ionic CLI (`npm install -g @ionic/cli`)
4. Google Maps API Key

### Step 1: Get Google Maps API Key

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create a new project or select existing project
3. Enable the following APIs:
   - Maps JavaScript API
   - Directions API
   - Places API
   - Geolocation API
4. Create credentials (API Key)
5. Restrict the API key (optional but recommended):
   - Application restrictions: HTTP referrers
   - API restrictions: Select the APIs listed above

### Step 2: Configure Google Maps API Key

Open `mobile/src/index.html` and replace `YOUR_GOOGLE_MAPS_API_KEY` with your actual API key:

```html
<script src="https://maps.googleapis.com/maps/api/js?key=YOUR_ACTUAL_API_KEY&libraries=places,geometry"></script>
```

### Step 3: Start the Backend Server

```bash
cd backend
npm install
npm start
```

The backend should start on `http://localhost:3000`

### Step 4: Start MongoDB

If using Docker:
```bash
docker-compose up -d
```

Or start MongoDB locally:
```bash
mongod
```

### Step 5: Start the Mobile Application

```bash
cd mobile
npm install
ionic serve
```

The application should open in your browser at `http://localhost:8100`

## Testing Guide

### Test 1: Map Navigation Flow

1. **Open the Application**
   - Navigate to `http://localhost:8100`
   - You should see the home page with voice command button and categories

2. **Select a Location**
   - Click on one of the category buttons (e.g., "مستشفيات" - Hospitals)
   - Wait for locations to load
   - You should see a list of places with "الاتجاهات" (Directions) button

3. **Open Map View**
   - Click the "الاتجاهات" button on any location card
   - The map view should open showing:
     - Your current location (blue circle marker)
     - Destination marker
     - Route polyline connecting them
     - Route info card showing distance and duration

4. **Verify Map Display**
   - Check that the map is centered and shows the entire route
   - Verify markers are visible
   - Check that route info displays correct distance and duration

### Test 2: Voice-Guided Navigation

1. **Start Navigation**
   - On the map view, click "بدء الملاحة الصوتية" (Start Voice Navigation)
   - You should hear an Arabic voice announcement of the first navigation step
   - A card should appear showing the current navigation instruction

2. **Verify Voice Announcements**
   - Listen for Arabic voice instructions
   - Check that the instruction includes:
     - Direction (e.g., "انعطف يسارًا" - Turn left)
     - Distance (e.g., "500 متر" - 500 meters)

3. **Test Step Progression**
   - If testing with actual GPS: Move along the route
   - The system should automatically advance to the next step when within 50 meters
   - Each new step should be announced via voice

4. **Stop Navigation**
   - Click "إيقاف الملاحة" (Stop Navigation)
   - Voice announcements should stop
   - Navigation card should disappear

### Test 3: Admin Dashboard

1. **Access Admin Login**
   - Click the settings icon (⚙️) in the top-right corner of the home page
   - You should see the admin login page

2. **Login as Admin**
   - Username: `admin`
   - Password: `admin`
   - Click "تسجيل الدخول" (Login)
   - You should be redirected to the admin dashboard

3. **Verify Dashboard Statistics**
   - Check that statistics cards show correct counts:
     - Total locations
     - Hospitals count
     - Police stations count
     - Ministries count
     - Municipalities count
   - Click on any stat card to filter locations by that category

4. **Test Location Management**
   - Click "عرض جميع الأماكن" (View All Locations)
   - You should see the manage locations page

### Test 4: CRUD Operations

1. **Add New Location**
   - Click the "+" button in the top-right corner
   - Fill in the form:
     - Name: "مستشفى الاختبار" (Test Hospital)
     - Category: Select "مستشفيات" (Hospitals)
     - Latitude: 31.9539
     - Longitude: 35.9106
     - Address: "عمان، الأردن" (Amman, Jordan)
     - Phone: "+962 6 123 4567"
     - Description: "مستشفى للاختبار" (Test hospital)
   - Click "إضافة" (Add)
   - Verify success toast message appears
   - Check that the new location appears in the list

2. **Edit Location**
   - Find the location you just added
   - Click "تعديل" (Edit) button
   - Modify the name to "مستشفى الاختبار المحدث" (Updated Test Hospital)
   - Click "تحديث" (Update)
   - Verify success toast message appears
   - Check that the location name is updated in the list

3. **Filter by Category**
   - Use the segment buttons at the top to filter by category
   - Select "مستشفيات" (Hospitals)
   - Verify only hospitals are displayed
   - Try other categories

4. **Search Locations**
   - Use the search bar to search for "اختبار" (Test)
   - Verify that only matching locations are displayed
   - Clear the search to see all locations again

5. **Delete Location**
   - Find the test location
   - Click "حذف" (Delete) button
   - Confirm deletion in the alert dialog
   - Verify success toast message appears
   - Check that the location is removed from the list

6. **Logout**
   - Click the logout icon in the top-right corner
   - Confirm logout
   - Verify you're redirected to the home page

## File Structure

### New Files Created

```
mobile/src/app/
├── pages/
│   ├── map-view/
│   │   ├── map-view.page.ts          # Map view component logic
│   │   ├── map-view.page.html        # Map view template
│   │   ├── map-view.page.scss        # Map view styles
│   │   ├── map-view.module.ts
│   │   └── map-view-routing.module.ts
│   └── admin/
│       ├── admin-login/
│       │   ├── admin-login.page.ts   # Admin login logic
│       │   ├── admin-login.page.html # Admin login template
│       │   └── admin-login.page.scss # Admin login styles
│       ├── admin-dashboard/
│       │   ├── admin-dashboard.page.ts   # Dashboard logic
│       │   ├── admin-dashboard.page.html # Dashboard template
│       │   └── admin-dashboard.page.scss # Dashboard styles
│       └── manage-locations/
│           ├── manage-locations.page.ts   # Location management logic
│           ├── manage-locations.page.html # Location management template
│           └── manage-locations.page.scss # Location management styles
└── services/
    ├── navigation.service.ts         # Navigation and voice guidance service
    └── admin.service.ts              # Admin authentication service
```

### Modified Files

```
mobile/src/
├── index.html                        # Added Google Maps API script
├── app/
│   ├── app-routing.module.ts        # Added routes for new pages
│   └── pages/
│       └── home/
│           ├── home.page.ts         # Added navigateToMap() method
│           └── home.page.html       # Added admin button and map navigation
```

## API Endpoints Used

### Backend Endpoints (Already Existing)

- `POST /get-places` - Get all places or filter by category
- `POST /add-place` - Add a new place
- `POST /update-place` - Update an existing place
- `POST /delete-place` - Delete a place (soft delete)
- `POST /search` - Search places by name or description
- `POST /get-nearby` - Get places near a location

### Google Maps APIs

- **Directions API**: Get route between two points
- **Maps JavaScript API**: Display interactive map
- **Geometry Library**: Calculate distances

## Configuration

### Default Location
- **City**: Amman, Jordan
- **Coordinates**: 31.9539, 35.9106
- **Used when**: GPS is unavailable or permission denied

### Admin Credentials
- **Username**: admin
- **Password**: admin
- **Note**: In production, implement proper authentication with hashed passwords

### Navigation Settings
- **Location Check Interval**: 5 seconds
- **Step Advancement Threshold**: 50 meters
- **Voice Language**: Arabic (ar-SA)

## Troubleshooting

### Issue: Map doesn't load
- **Solution**: Check that Google Maps API key is correctly configured in `index.html`
- Verify that Maps JavaScript API is enabled in Google Cloud Console
- Check browser console for API errors

### Issue: Voice navigation doesn't work
- **Solution**: Ensure browser has permission to use Text-to-Speech
- Check that device volume is not muted
- Verify that Arabic language pack is available on the device

### Issue: Location not detected
- **Solution**: Grant location permission when prompted
- Check that GPS is enabled on the device
- Application will fall back to default location (Amman) if GPS unavailable

### Issue: Admin login fails
- **Solution**: Verify credentials (admin/admin)
- Check browser console for errors
- Clear localStorage and try again

### Issue: Backend connection fails
- **Solution**: Ensure backend server is running on port 3000
- Check MongoDB is running
- Verify CORS is properly configured in backend

## Next Steps

1. **Replace API Key**: Update Google Maps API key with your own
2. **Test on Device**: Test the application on actual mobile devices
3. **Add More Locations**: Use admin dashboard to add government locations
4. **Customize Voice**: Adjust voice settings in navigation service
5. **Enhance Security**: Implement proper admin authentication for production

## Support

For issues or questions:
1. Check browser console for errors
2. Verify all services are running (backend, MongoDB)
3. Review this setup guide
4. Check that all dependencies are installed

## Summary

You have successfully implemented:
- ✅ Interactive map navigation with Google Maps
- ✅ Voice-guided turn-by-turn navigation in Arabic
- ✅ Admin dashboard with authentication
- ✅ Complete CRUD operations for location management
- ✅ Category filtering and search functionality
- ✅ Accessibility features for visually impaired users

The GuideMe application is now ready for testing and further development!

