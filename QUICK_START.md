# 🚀 Quick Start Guide

## Running the Application

### Quick Start
- **Windows**: Double-click `START_APP.bat`
- **macOS/Linux**: Run `./start_app.sh` (uses `.venv311` if available)

### Using Command Line
```bash
cd "/path/to/Diabetic Retinopathy"
python deployment/app_efficientnet_only.py
```

The application will start on: **http://localhost:5000**

---

## What's Included

### ✅ Web Application
- **File**: `deployment/app_with_grading.py`
- **Features**: 
  - Complete DR detection (Segmentation + Grading + GradCAM)
  - **🤖 LLM Hybrid Mode** (optional - requires API key)
  - DR severity classification (Grade 0-4)
  - Visual lesion analysis with attention maps
  - GradCAM explainability (shows where model focuses)
  - Blockchain-based storage (optional)
  - Confidence scores

**Enable LLM Hybrid Mode**: 
1. Copy `.env.example` to `.env`
2. Add your OpenAI API key to `.env`
3. Restart the app

📘 See [LLM_HYBRID_GUIDE.md](LLM_HYBRID_GUIDE.md) for detailed setup instructions

### ✅ Trained Models
- **Location**: `results/models/`
- **Segmentation**: 4 U-Net models (MA, HEM, EX, SE)
- **Grading**: 12 classifiers (3 types × 4 lesions)
- **Best Performance**: HEM-XGBoost (89.15% accuracy)



### ✅ Documentation
- `README.md` - Project overview
- `TRAINING_GUIDE.md` - Training instructions
- `DEPLOYMENT_GUIDE.md` - Deployment guide
- `PROJECT_SUMMARY.md` - Technical summary

---

## Project Structure

```
Diabetic Retnopathy/
├── START_APP.bat              # Windows launcher
├── start_app.sh               # macOS/Linux launcher
├── deployment/
│   ├── app_with_grading.py    # Main application
│   └── templates/
│       └── index_grading.html # Web interface
├── results/
│   ├── models/                # All trained models
│   └── features/              # Extracted features
├── src/
│   ├── training/              # Training scripts
│   ├── models/                # Model architectures
│   └── features/              # Feature extraction
├── config/                    # Configuration files
└── data/                      # Dataset

```

---

## Requirements

- Python 3.11+
- All dependencies: `pip install -r requirements.txt`
- Trained models in `results/models/`


---

## Usage
1. **Windows**: Double-click `START_APP.bat`
   **macOS/Linux**: Run `./start_app.sh` in terminal
2. Open browser: http://localhost:5000
3. Upload fundus image from `data/` folder
4. View DR detection results with:
   - **Segmentation masks**: Shows detected lesions (MA, HEM, EX, SE)
   - **GradCAM heatmaps**: Shows where model focused (red = high attention)
   - **DR Grade**: Severity classification with confidence scores

---

## Documentation

For detailed information, refer to:
- `README.md` for project overview
- `TRAINING_GUIDE.md` for retraining models
