# 🧭 Navigation Features Documentation

## Overview

This document describes the new navigation features implemented in the GuideMe mobile app. These features enable users to:

1. **Get Current Location** - Real-time GPS location tracking
2. **Sort Places by Distance** - Display places sorted by proximity
3. **Draw Route on Map** - Visual route display from current location to destination
4. **Progressive Route Removal** - Route line disappears as user moves along it
5. **Simulation Mode** - Test navigation without physical movement

---

## 📍 Feature 1: Get Current Location

### Implementation

**Service**: `LocationService` (`mobile/src/app/services/location.service.ts`)

**Key Features**:
- Real-time location tracking using RxJS BehaviorSubject
- Observable stream for location updates (`location$`)
- Timestamp tracking for each location update
- Mock location support for development (Amman, Jordan: 31.95239328120352, 35.9141952796672)

**Usage**:
```typescript
// Get current location once
const location = await this.locationService.getCurrentLocation();

// Subscribe to real-time location updates
this.locationService.location$.subscribe(location => {
  console.log('Location updated:', location);
});

// Watch location continuously
this.locationService.watchLocation((location) => {
  // Handle location updates
});
```

**Interface**:
```typescript
interface LocationCoordinates {
  lat: number;
  lng: number;
  accuracy?: number;
  altitude?: number;
  heading?: number;
  speed?: number;
  timestamp?: number;  // NEW
}
```

---

## 📏 Feature 2: Sort Places by Distance

### Implementation

**Service**: `PlacesService` (`mobile/src/app/services/places.service.ts`)

**Key Features**:
- Haversine formula for accurate distance calculation
- Automatic distance calculation for all places
- Distance formatting in Arabic (meters/kilometers)
- Sorting by shortest distance first

**Methods**:

1. **`getPlacesSortedByDistance(category?: string)`**
   - Fetches places from backend
   - Calculates distance from current location
   - Sorts by distance (nearest first)
   - Returns places with `distance` and `distanceText` fields

2. **`addDistanceToPlaces(places: Place[])`**
   - Adds distance info to existing places array
   - Returns updated places with distance data

3. **`sortPlacesByDistance(places: Place[])`**
   - Sorts existing places array by distance
   - Assumes distance field already exists

**Usage**:
```typescript
// Get places sorted by distance
const places = await this.placesService.getPlacesSortedByDistance();

// Get hospitals sorted by distance
const hospitals = await this.placesService.getPlacesSortedByDistance('hospital');
```

**Updated Place Interface**:
```typescript
interface Place {
  _id?: string;
  name: string;
  category: string;
  lat: number;
  lng: number;
  address?: string;
  phone?: string;
  description?: string;
  distance?: number;        // NEW - distance in km
  distanceText?: string;    // NEW - formatted distance (e.g., "500 م" or "2.5 كم")
  isActive?: boolean;
  createdAt?: Date;
  updatedAt?: Date;
}
```

**UI Display**:
- Home page now shows distance badge on each place card
- Places are automatically sorted by distance when loaded
- Distance updates when location changes

---

## 🗺️ Feature 3: Draw Route on Map

### Implementation

**Service**: `RouteService` (`mobile/src/app/services/route.service.ts`)

**Key Features**:
- Uses Google Maps DirectionsService for route calculation
- Draws route polyline on map
- Stores route points for progressive removal
- Separate polylines for traversed (green) and remaining (blue) portions

**Methods**:

1. **`setMap(map: any)`**
   - Sets the Google Maps instance

2. **`drawRoute(originLat, originLng, destLat, destLng)`**
   - Gets directions from Google Maps
   - Extracts route points
   - Draws route polyline on map
   - Returns true if successful

3. **`clearRoute()`**
   - Removes all route polylines from map
   - Resets route state

**Usage**:
```typescript
// Set map instance
this.routeService.setMap(this.map);

// Draw route
const success = await this.routeService.drawRoute(
  currentLat, currentLng,
  destLat, destLng
);
```

**Route Visualization**:
- **Blue line**: Remaining route ahead
- **Green line**: Traversed route behind user
- **Stroke weight**: 6px
- **Opacity**: 0.8 (blue), 0.6 (green)

---

## 🚶 Feature 4: Progressive Route Removal

### Implementation

**Service**: `RouteService` (`mobile/src/app/services/route.service.ts`)

**Key Features**:
- Tracks user position along route
- Finds closest point on route to current location
- Updates polylines to show only remaining route
- Traversed portion shown in different color

**Methods**:

1. **`startNavigation()`**
   - Enables navigation mode
   - Starts tracking route progress

2. **`updateRouteProgress(currentLat, currentLng)`**
   - Finds closest point on route
   - Updates current position index
   - Redraws polylines to show progress

3. **`stopNavigation()`**
   - Disables navigation mode
   - Stops route progress tracking

**How It Works**:
1. Route is divided into points
2. As user moves, closest point on route is found
3. Route is split into:
   - **Traversed portion** (start → current position) - Green
   - **Remaining portion** (current position → end) - Blue
4. Polylines are updated in real-time

**Usage in Map View**:
```typescript
// Start navigation
this.routeService.startNavigation();

// Subscribe to location updates
this.locationService.location$.subscribe(location => {
  if (location) {
    // Update route progress automatically
    this.routeService.updateRouteProgress(location.lat, location.lng);
  }
});
```

---

## 🎮 Feature 5: Simulation Mode

### Implementation

**Service**: `SimulationService` (`mobile/src/app/services/simulation.service.ts`)

**Key Features**:
- Simulates user movement along route
- Adjustable speed (0.5x to 10x)
- Play/pause/stop controls
- Skip forward/backward
- Progress tracking
- Observable streams for position and state

**Methods**:

1. **`startSimulation(routePoints, speed)`**
   - Starts simulating movement along route
   - Default speed: 1 point per second

2. **`stopSimulation()`**
   - Stops simulation completely
   - Resets state

3. **`pauseSimulation()`**
   - Pauses simulation temporarily

4. **`resumeSimulation()`**
   - Resumes paused simulation

5. **`setSpeed(speed)`**
   - Changes simulation speed (0.1x to 10x)

6. **`skipForward(points)` / `skipBackward(points)`**
   - Jumps forward/backward by N points

7. **`jumpToPoint(index)`**
   - Jumps to specific point on route

**Observables**:

1. **`position$`** - Emits current simulated position
2. **`simulationState$`** - Emits simulation state updates

**Simulation State Interface**:
```typescript
interface SimulationState {
  isActive: boolean;
  currentPosition: LocationCoordinates | null;
  currentIndex: number;
  totalPoints: number;
  speed: number;
  progressPercentage: number;
}
```

**Usage**:
```typescript
// Get route points
const routePoints = this.routeService.getRoutePoints();

// Start simulation at 2x speed
this.simulationService.startSimulation(routePoints, 2);

// Subscribe to position updates
this.simulationService.position$.subscribe(position => {
  if (position) {
    // Update map marker
    this.marker.setPosition(position);
    
    // Update route progress
    this.routeService.updateRouteProgress(position.lat, position.lng);
  }
});

// Subscribe to state updates
this.simulationService.simulationState$.subscribe(state => {
  console.log(`Progress: ${state.progressPercentage}%`);
});
```

---

## 🎯 Integration in Map View Page

### Updated Components

**File**: `mobile/src/app/pages/map-view/map-view.page.ts`

**New Features**:
- Real-time location tracking during navigation
- Simulation mode with controls
- Progressive route removal
- Route visualization

**UI Controls**:

1. **Navigation Button** - Start voice-guided navigation
2. **Simulation Button** - Start simulation mode
3. **Simulation Controls**:
   - Stop button
   - Pause/Resume buttons
   - Skip forward/backward buttons
   - Speed slider (0.5x to 5x)
   - Progress bar

**HTML Template**: `mobile/src/app/pages/map-view/map-view.page.html`

---

## 🏠 Home Page Updates

### Distance Display

**File**: `mobile/src/app/pages/home/home.page.ts`

**Changes**:
- Uses `getPlacesSortedByDistance()` instead of `getPlaces()`
- Places automatically sorted by distance
- Distance badge displayed on each place card

**HTML Template**: `mobile/src/app/pages/home/home.page.html`

**UI Updates**:
- Green distance badge on each place card
- Shows formatted distance (e.g., "500 م" or "2.5 كم")
- Nearest places appear first

---

## 🧪 Testing Guide

### 1. Test Current Location
```
1. Open the app
2. Go to home page
3. Check console for location logs
4. Verify mock location: 31.95239328120352, 35.9141952796672 (Amman)
```

### 2. Test Distance Sorting
```
1. Open home page
2. Click on a category (e.g., "مستشفيات")
3. Verify places are sorted by distance
4. Check distance badges on cards
5. Nearest place should be at the top
```

### 3. Test Route Drawing
```
1. Click on a place
2. Navigate to map view
3. Wait for route to load
4. Verify blue route line appears
5. Check route info card shows distance and duration
```

### 4. Test Progressive Route Removal
```
1. On map view, click "بدء الملاحة الصوتية"
2. Location will update (using mock data)
3. Watch route line change color as you "move"
4. Green line should appear behind current position
5. Blue line should show remaining route
```

### 5. Test Simulation Mode
```
1. On map view, click "بدء المحاكاة"
2. Watch marker move along route automatically
3. Test controls:
   - Pause/Resume
   - Skip forward/backward
   - Change speed slider
4. Watch route line progressively disappear
5. Check progress bar updates
6. Verify simulation completes at destination
```

---

## 📊 Technical Details

### Distance Calculation

**Haversine Formula**:
```typescript
calculateDistance(lat1, lng1, lat2, lng2): number {
  const R = 6371; // Earth's radius in km
  const dLat = this.toRad(lat2 - lat1);
  const dLng = this.toRad(lng2 - lng1);

  const a =
    Math.sin(dLat / 2) * Math.sin(dLat / 2) +
    Math.cos(this.toRad(lat1)) *
      Math.cos(this.toRad(lat2)) *
      Math.sin(dLng / 2) *
      Math.sin(dLng / 2);

  const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
  return R * c; // Distance in km
}
```

### Route Point Tracking

- Route divided into points from Google Maps overview_path
- Each point has lat, lng, and distanceFromStart
- Current position tracked by index in points array
- Closest point found using Haversine distance

### Performance Considerations

- Location updates throttled to avoid excessive calculations
- Route points cached to avoid re-fetching
- Polylines updated efficiently using setPath()
- Simulation uses interval instead of continuous loop

---

## 🚀 Next Steps

### Recommended Enhancements

1. **Real GPS Integration**
   - Replace mock location with Capacitor Geolocation
   - Handle location permissions
   - Add error handling for GPS unavailable

2. **Offline Maps**
   - Cache map tiles for offline use
   - Store routes locally

3. **Voice Announcements**
   - Announce distance to next turn
   - Alert when approaching destination
   - Provide turn-by-turn voice guidance

4. **Route Optimization**
   - Multiple route options
   - Avoid obstacles
   - Accessibility-friendly routes

5. **Battery Optimization**
   - Reduce location update frequency
   - Pause tracking when app in background

---

## 📝 Summary

All five navigation features have been successfully implemented:

✅ **Get Current Location** - Real-time GPS tracking with observables  
✅ **Sort Places by Distance** - Automatic distance calculation and sorting  
✅ **Draw Route on Map** - Visual route display with Google Maps  
✅ **Progressive Route Removal** - Route line disappears as user moves  
✅ **Simulation Mode** - Full simulation with controls for testing  

The features are fully integrated into the existing GuideMe app and work with the current map integration and places database.

