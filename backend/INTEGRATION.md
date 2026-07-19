# React Frontend Integration Guide

This guide explains how the React frontend integrates with the Flask backend API.

## Changes Made to Frontend

### 1. Removed TensorFlow.js Dependencies

- Removed `@teachablemachine/image` import
- Removed client-side model loading code
- Removed local model file references

### 2. Added Backend API Integration

The frontend now calls the Flask backend `/api/predict` endpoint instead of using client-side TensorFlow.js.

### 3. Updated ReportComplaint Component

**File**: `src/components/citizen/ReportComplaint.js`

**Key Changes**:
- Replaced `processImageWithAI()` to call Flask API
- Updated form submission to use backend API
- Removed model loading state management
- Added API base URL configuration

## API Integration Details

### Environment Variable

Add to your React `.env` file:
```
REACT_APP_API_URL=http://localhost:5000/api
```

### API Endpoint Usage

**Predict Endpoint**:
```javascript
POST /api/predict
Content-Type: multipart/form-data

FormData:
- image: File/Blob
- latitude: string
- longitude: string
- description: string (optional)
- user_id: string (optional)

Response:
{
  "label": "Pothole",
  "confidence": 0.95,
  "department": "Road Authority",
  "report_id": 1
}
```

### Code Example

```javascript
// Convert data URL to blob
const dataUrlToBlob = (dataUrl) => {
  const arr = dataUrl.split(',');
  const mime = arr[0].match(/:(.*?);/)[1];
  const bstr = atob(arr[1]);
  let n = bstr.length;
  const u8arr = new Uint8Array(n);
  while (n--) {
    u8arr[n] = bstr.charCodeAt(n);
  }
  return new Blob([u8arr], { type: mime });
};

// Call API
const formData = new FormData();
formData.append('image', blob, 'image.jpg');
formData.append('latitude', latitude.toString());
formData.append('longitude', longitude.toString());
formData.append('description', description);
if (user_id) formData.append('user_id', user_id);

const response = await fetch(`${API_BASE_URL}/predict`, {
  method: 'POST',
  body: formData
});

const result = await response.json();
```

## Running the Application

### 1. Start Flask Backend

```bash
cd backend
python app.py
```

Backend runs on `http://localhost:5000`

### 2. Start React Frontend

```bash
npm start
```

Frontend runs on `http://localhost:3000`

### 3. Configure CORS

The Flask backend is configured to accept requests from any origin. For production, update CORS settings in `backend/app.py`:

```python
CORS(app, resources={r"/api/*": {"origins": ["http://localhost:3000"]}})
```

## Testing

1. Open React app in browser
2. Navigate to Report Complaint page
3. Upload or capture an image
4. Image is sent to Flask backend for prediction
5. Results are displayed in the UI

## Troubleshooting

### CORS Errors
- Ensure Flask backend is running
- Check CORS configuration in `app.py`
- Verify API URL in React `.env` file

### Image Upload Errors
- Check file size (max 16MB)
- Verify image format (jpg, png, etc.)
- Check browser console for errors

### API Connection Errors
- Verify Flask server is running on port 5000
- Check network tab in browser DevTools
- Verify API_BASE_URL environment variable

