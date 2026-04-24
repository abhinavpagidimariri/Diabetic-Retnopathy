#!/bin/bash

# Activate the preferred Python 3.11 virtual environment.
if [ -d .venv311 ]; then
    source .venv311/bin/activate
elif [ -d .venv ]; then
    source .venv/bin/activate
else
    echo "Error: No virtual environment found. Create one with Python 3.11 and install dependencies."
    exit 1
fi

# Print startup messages
echo "Starting Diabetic Retinopathy Analysis System..."
echo "==============================================="
echo ""
echo "Mode: Complete DR Detection (Segmentation + Grading + GradCAM)"
echo "Features: DR severity classification, lesion analysis, GradCAM explainability"
echo ""
echo "Launching Flask Application..."
echo ""

# Run the application
python deployment/app_efficientnet_only.py