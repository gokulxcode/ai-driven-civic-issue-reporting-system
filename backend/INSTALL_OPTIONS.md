# Installation Options

## TensorFlow Compatibility Issue

If you're getting this error:
```
ERROR: No matching distribution found for tensorflow==2.15.0
```

This means:
- You have **Python 3.13** (very new version)
- TensorFlow 2.15.0 doesn't support Python 3.13
- Only TensorFlow 2.20.0+ supports Python 3.13

## Solution Options

### Option 1: Install Compatible TensorFlow (Recommended)

```bash
cd backend
pip install tensorflow>=2.20.0
```

This installs the latest TensorFlow that supports Python 3.13.

### Option 2: Use Minimal Installation (Without ML)

If you don't need ML predictions right now:

```bash
cd backend
pip install -r requirements-minimal.txt
```

This installs everything except TensorFlow. The app will work, but:
- AI predictions won't work
- You can manually select category when reporting
- All other features work normally

### Option 3: Use Python 3.11 (For TensorFlow 2.15)

If you want TensorFlow 2.15.0 specifically:

1. Install Python 3.11 from python.org
2. Create virtual environment:
   ```bash
   python3.11 -m venv venv
   venv\Scripts\activate
   ```
3. Install requirements:
   ```bash
   pip install -r requirements.txt
   ```

## Quick Fix

**Easiest Solution:**

```bash
cd backend
pip install tensorflow>=2.20.0
pip install -r requirements-minimal.txt
```

This will:
- Install TensorFlow 2.20.0+ (compatible with Python 3.13)
- Install all other dependencies
- Everything will work

## Updated Requirements

I've updated `requirements.txt` to use `tensorflow>=2.20.0` which works with Python 3.13.

The app will still work without TensorFlow - you just won't have AI predictions.

