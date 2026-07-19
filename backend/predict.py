import tensorflow as tf
import numpy as np
from PIL import Image
import os

# Class labels mapping (adjust based on your model)
CLASS_LABELS = ['Pothole', 'Garbage', 'Sewage', 'StreetLight', 'FallenTree']

def load_model(model_path):
    """
    Load TensorFlow SavedModel from the specified path.
    
    Args:
        model_path: Path to the SavedModel directory
        
    Returns:
        Loaded TensorFlow model
    """
    try:
        if os.path.isdir(model_path):
            model = tf.saved_model.load(model_path)
            print(f"Model loaded successfully from {model_path}")
            return model
        else:
            raise FileNotFoundError(f"Model path not found: {model_path}")
    except Exception as e:
        print(f"Error loading model: {e}")
        raise

def preprocess_image(image_path, target_size=(224, 224)):
    """
    Preprocess image for model prediction.
    
    Args:
        image_path: Path to the image file
        target_size: Target size for resizing (width, height)
        
    Returns:
        Preprocessed image array
    """
    try:
        # Load and resize image
        img = Image.open(image_path)
        img = img.convert('RGB')
        img = img.resize(target_size)
        
        # Convert to numpy array and normalize
        img_array = np.array(img) / 255.0
        
        # Add batch dimension
        img_array = np.expand_dims(img_array, axis=0)
        
        return img_array
    except Exception as e:
        raise Exception(f"Error preprocessing image: {str(e)}")

def predict_image(model, image_path):
    """
    Predict the class of an image using the loaded model.
    
    Args:
        model: Loaded TensorFlow model
        image_path: Path to the image file
        
    Returns:
        Dictionary with 'label' and 'confidence'
    """
    try:
        # Preprocess image
        processed_image = preprocess_image(image_path)
        
        # Make prediction
        # Handle both SavedModel and Keras model formats
        if hasattr(model, 'signatures'):
            # SavedModel format
            infer = model.signatures['serving_default']
            prediction = infer(tf.constant(processed_image, dtype=tf.float32))
            
            # Extract prediction values (adjust based on your model output)
            if isinstance(prediction, dict):
                # Get the first output tensor
                output_key = list(prediction.keys())[0]
                predictions = prediction[output_key].numpy()[0]
            else:
                predictions = prediction.numpy()[0]
        else:
            # Keras model format
            predictions = model.predict(processed_image, verbose=0)[0]
        
        # Get predicted class and confidence
        predicted_class_idx = np.argmax(predictions)
        confidence = float(predictions[predicted_class_idx])
        
        # Map to label
        if predicted_class_idx < len(CLASS_LABELS):
            label = CLASS_LABELS[predicted_class_idx]
        else:
            label = f"Class_{predicted_class_idx}"
        
        return {
            'label': label,
            'confidence': confidence
        }
        
    except Exception as e:
        raise Exception(f"Error during prediction: {str(e)}")

