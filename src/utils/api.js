// API utility functions for Flask backend

const API_BASE_URL = process.env.REACT_APP_API_URL || 'http://localhost:5000/api';

/**
 * Fetch all reports for a user
 * @param {string} userId - Optional user ID to filter reports
 * @returns {Promise<Array>} Array of report objects
 */
export const fetchReports = async (userId = null) => {
  try {
    const url = userId 
      ? `${API_BASE_URL}/reports?user_id=${userId}`
      : `${API_BASE_URL}/reports`;
    
    const response = await fetch(url);
    
    if (!response.ok) {
      throw new Error(`Failed to fetch reports: ${response.statusText}`);
    }
    
    const data = await response.json();
    return data;
  } catch (error) {
    console.error('Error fetching reports:', error);
    throw error;
  }
};

/**
 * Fetch a single report by ID
 * @param {number|string} reportId - Report ID
 * @returns {Promise<Object>} Report object with full details
 */
export const fetchReport = async (reportId) => {
  try {
    const response = await fetch(`${API_BASE_URL}/reports/${encodeURIComponent(reportId)}`);
    
    if (!response.ok) {
      if (response.status === 404) {
        throw new Error('Report not found');
      }
      let errorData;
      try {
        errorData = await response.json();
      } catch {
        errorData = { error: `HTTP ${response.status}: ${response.statusText}` };
      }
      throw new Error(errorData.error || `Failed to fetch report: ${response.statusText}`);
    }
    
    const data = await response.json();
    return data;
  } catch (error) {
    console.error('Error fetching report:', error);
    throw error;
  }
};

/**
 * Submit a prediction request with image
 * @param {FormData} formData - FormData containing image, latitude, longitude, description, user_id
 * @returns {Promise<Object>} Prediction result with label, confidence, department, report_id
 */
export const submitPrediction = async (formData) => {
  try {
    const response = await fetch(`${API_BASE_URL}/predict`, {
      method: 'POST',
      body: formData
    });
    
    if (!response.ok) {
      const errorData = await response.json().catch(() => ({}));
      throw new Error(errorData.error || `Failed to submit prediction: ${response.statusText}`);
    }
    
    const data = await response.json();
    return data;
  } catch (error) {
    console.error('Error submitting prediction:', error);
    throw error;
  }
};

/**
 * Check backend health
 * @returns {Promise<Object>} Health status
 */
export const checkHealth = async () => {
  try {
    const response = await fetch(`${API_BASE_URL}/health`);
    
    if (!response.ok) {
      throw new Error('Backend health check failed');
    }
    
    const data = await response.json();
    return data;
  } catch (error) {
    console.error('Error checking health:', error);
    throw error;
  }
};
