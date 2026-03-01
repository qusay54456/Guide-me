# 🔌 GuideMe API Examples

Complete collection of API endpoint examples for testing and development.

**Base URL:** `http://localhost:3000`

---

## 📋 Table of Contents

1. [Health Check](#health-check)
2. [Get Places](#get-places)
3. [Search Places](#search-places)
4. [Get Single Place](#get-single-place)
5. [Get Nearby Places](#get-nearby-places)
6. [Add Place](#add-place)
7. [Update Place](#update-place)
8. [Delete Place](#delete-place)
9. [Get Categories](#get-categories)

---

## Health Check

Check if the backend is running.

### Request

```bash
curl http://localhost:3000/health
```

### Response

```json
{
  "status": "ok",
  "timestamp": "2025-10-31T12:00:00.000Z",
  "service": "GuideMe Backend"
}
```

---

## Get Places

Get all places or filter by category.

### Get All Places

```bash
curl -X POST http://localhost:3000/get-places \
  -H "Content-Type: application/json" \
  -d '{}'
```

### Get Places by Category

```bash
# Get all hospitals
curl -X POST http://localhost:3000/get-places \
  -H "Content-Type: application/json" \
  -d '{"category":"hospital"}'

# Get all ministries
curl -X POST http://localhost:3000/get-places \
  -H "Content-Type: application/json" \
  -d '{"category":"ministry"}'

# Get all police stations
curl -X POST http://localhost:3000/get-places \
  -H "Content-Type: application/json" \
  -d '{"category":"police"}'
```

### Response

```json
{
  "success": true,
  "count": 3,
  "data": [
    {
      "_id": "507f1f77bcf86cd799439011",
      "name": "مستشفى الملك حسين",
      "category": "hospital",
      "lat": 31.9522,
      "lng": 35.9332,
      "address": "عمان، الأردن",
      "phone": "+962-6-5300460",
      "description": "مستشفى حكومي رئيسي في عمان",
      "isActive": true,
      "createdAt": "2025-10-31T12:00:00.000Z",
      "updatedAt": "2025-10-31T12:00:00.000Z"
    }
  ]
}
```

---

## Search Places

Search places by name, description, or address.

### Request

```bash
# Search in Arabic
curl -X POST http://localhost:3000/search \
  -H "Content-Type: application/json" \
  -d '{"query":"مستشفى"}'

# Search in English
curl -X POST http://localhost:3000/search \
  -H "Content-Type: application/json" \
  -d '{"query":"hospital"}'

# Search by location
curl -X POST http://localhost:3000/search \
  -H "Content-Type: application/json" \
  -d '{"query":"عمان"}'
```

### Response

```json
{
  "success": true,
  "count": 3,
  "data": [
    {
      "_id": "507f1f77bcf86cd799439011",
      "name": "مستشفى الملك حسين",
      "category": "hospital",
      "lat": 31.9522,
      "lng": 35.9332,
      "address": "عمان، الأردن",
      "phone": "+962-6-5300460",
      "description": "مستشفى حكومي رئيسي في عمان",
      "isActive": true
    }
  ]
}
```

---

## Get Single Place

Get details of a specific place by ID.

### Request

```bash
curl -X POST http://localhost:3000/get-place \
  -H "Content-Type: application/json" \
  -d '{"id":"507f1f77bcf86cd799439011"}'
```

### Response

```json
{
  "success": true,
  "data": {
    "_id": "507f1f77bcf86cd799439011",
    "name": "مستشفى الملك حسين",
    "category": "hospital",
    "lat": 31.9522,
    "lng": 35.9332,
    "address": "عمان، الأردن",
    "phone": "+962-6-5300460",
    "description": "مستشفى حكومي رئيسي في عمان",
    "isActive": true,
    "createdAt": "2025-10-31T12:00:00.000Z",
    "updatedAt": "2025-10-31T12:00:00.000Z"
  }
}
```

---

## Get Nearby Places

Find places near a specific location.

### Request

```bash
# Get all places within 10km of Amman center
curl -X POST http://localhost:3000/get-nearby \
  -H "Content-Type: application/json" \
  -d '{
    "lat": 31.9539,
    "lng": 35.9106,
    "radius": 10
  }'

# Get only hospitals within 5km
curl -X POST http://localhost:3000/get-nearby \
  -H "Content-Type: application/json" \
  -d '{
    "lat": 31.9539,
    "lng": 35.9106,
    "radius": 5,
    "category": "hospital"
  }'
```

### Response

```json
{
  "success": true,
  "count": 5,
  "data": [
    {
      "_id": "507f1f77bcf86cd799439011",
      "name": "مستشفى الملك حسين",
      "category": "hospital",
      "lat": 31.9522,
      "lng": 35.9332,
      "address": "عمان، الأردن",
      "phone": "+962-6-5300460",
      "description": "مستشفى حكومي رئيسي في عمان",
      "isActive": true,
      "distance": "2.45"
    }
  ]
}
```

---

## Add Place

Add a new place to the database.

### Request

```bash
curl -X POST http://localhost:3000/add-place \
  -H "Content-Type: application/json" \
  -d '{
    "name": "مستشفى الأمير حمزة",
    "category": "hospital",
    "lat": 31.9686,
    "lng": 35.8760,
    "address": "الأشرفية، عمان",
    "phone": "+962-6-4775111",
    "description": "مستشفى حكومي متخصص"
  }'
```

### Response

```json
{
  "success": true,
  "message": "Place added successfully",
  "data": {
    "_id": "507f1f77bcf86cd799439012",
    "name": "مستشفى الأمير حمزة",
    "category": "hospital",
    "lat": 31.9686,
    "lng": 35.8760,
    "address": "الأشرفية، عمان",
    "phone": "+962-6-4775111",
    "description": "مستشفى حكومي متخصص",
    "isActive": true,
    "createdAt": "2025-10-31T12:00:00.000Z",
    "updatedAt": "2025-10-31T12:00:00.000Z"
  }
}
```

---

## Update Place

Update an existing place.

### Request

```bash
curl -X POST http://localhost:3000/update-place \
  -H "Content-Type: application/json" \
  -d '{
    "id": "507f1f77bcf86cd799439011",
    "phone": "+962-6-5300461",
    "description": "مستشفى حكومي رئيسي في عمان - محدث"
  }'
```

### Response

```json
{
  "success": true,
  "message": "Place updated successfully",
  "data": {
    "_id": "507f1f77bcf86cd799439011",
    "name": "مستشفى الملك حسين",
    "category": "hospital",
    "lat": 31.9522,
    "lng": 35.9332,
    "address": "عمان، الأردن",
    "phone": "+962-6-5300461",
    "description": "مستشفى حكومي رئيسي في عمان - محدث",
    "isActive": true,
    "updatedAt": "2025-10-31T12:30:00.000Z"
  }
}
```

---

## Delete Place

Soft delete a place (sets isActive to false).

### Request

```bash
curl -X POST http://localhost:3000/delete-place \
  -H "Content-Type: application/json" \
  -d '{"id":"507f1f77bcf86cd799439011"}'
```

### Response

```json
{
  "success": true,
  "message": "Place deleted successfully",
  "data": {
    "_id": "507f1f77bcf86cd799439011",
    "name": "مستشفى الملك حسين",
    "category": "hospital",
    "isActive": false,
    "updatedAt": "2025-10-31T12:45:00.000Z"
  }
}
```

---

## Get Categories

Get all available place categories.

### Request

```bash
curl http://localhost:3000/categories
```

### Response

```json
{
  "success": true,
  "data": [
    "hospital",
    "ministry",
    "police",
    "court",
    "municipality"
  ]
}
```

---

## 🧪 Testing with Postman

### Import Collection

1. Open Postman
2. Click "Import"
3. Create a new collection called "GuideMe API"
4. Add the base URL as a variable: `{{baseUrl}}` = `http://localhost:3000`
5. Add each endpoint from above

### Environment Variables

```json
{
  "baseUrl": "http://localhost:3000",
  "testPlaceId": "507f1f77bcf86cd799439011"
}
```

---

## 🔍 Error Responses

### 400 Bad Request

```json
{
  "success": false,
  "error": "Name, category, latitude, and longitude are required"
}
```

### 404 Not Found

```json
{
  "success": false,
  "error": "Place not found"
}
```

### 500 Internal Server Error

```json
{
  "success": false,
  "error": "Internal server error"
}
```

---

## 📝 Notes

- All POST requests require `Content-Type: application/json` header
- Place IDs are MongoDB ObjectIds (24 character hex strings)
- Coordinates use decimal degrees (lat/lng)
- Distance is calculated in kilometers
- All responses include a `success` boolean field
- Soft delete keeps data but sets `isActive: false`

---

## 🚀 Quick Test Script

Save this as `test-api.sh`:

```bash
#!/bin/bash

BASE_URL="http://localhost:3000"

echo "Testing GuideMe API..."
echo ""

echo "1. Health Check"
curl -s $BASE_URL/health | jq
echo ""

echo "2. Get All Places"
curl -s -X POST $BASE_URL/get-places \
  -H "Content-Type: application/json" \
  -d '{}' | jq '.count'
echo ""

echo "3. Search for Hospitals"
curl -s -X POST $BASE_URL/search \
  -H "Content-Type: application/json" \
  -d '{"query":"مستشفى"}' | jq '.count'
echo ""

echo "4. Get Categories"
curl -s $BASE_URL/categories | jq
echo ""

echo "All tests completed!"
```

Run with: `chmod +x test-api.sh && ./test-api.sh`

---

**Happy Testing! 🧪**

