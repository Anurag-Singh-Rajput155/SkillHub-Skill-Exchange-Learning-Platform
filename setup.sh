#!/bin/bash

# SkillExchange Setup Script
# This script initializes the Django project with all necessary configurations

echo "╔════════════════════════════════════════════════════════════╗"
echo "║      SkillExchange Platform - Setup & Initialization       ║"
echo "╚════════════════════════════════════════════════════════════╝"
echo ""

# Check if Python is installed
if ! command -v python3 &> /dev/null; then
    echo "❌ Python 3 is not installed. Please install Python 3.8 or higher."
    exit 1
fi

echo "✓ Python 3 detected"
echo ""

# Create virtual environment if it doesn't exist
if [ ! -d "venv" ]; then
    echo "📦 Creating virtual environment..."
    python3 -m venv venv
    echo "✓ Virtual environment created"
else
    echo "✓ Virtual environment already exists"
fi

echo ""
echo "🔌 Activating virtual environment..."
source venv/bin/activate

echo ""
echo "📥 Installing dependencies..."
pip install -r requirements.txt -q
echo "✓ Dependencies installed"

echo ""
echo "🗄️ Running database migrations..."
python manage.py makemigrations
python manage.py migrate
echo "✓ Database migrations completed"

echo ""
echo "📊 Collecting static files..."
python manage.py collectstatic --noinput -q
echo "✓ Static files collected"

echo ""
echo "╔════════════════════════════════════════════════════════════╗"
echo "║                   Setup Complete! 🎉                        ║"
echo "╠════════════════════════════════════════════════════════════╣"
echo "║                                                              ║"
echo "║  Next Steps:                                               ║"
echo "║  1. Create superuser: python manage.py createsuperuser     ║"
echo "║  2. Start server: python manage.py runserver               ║"
echo "║  3. Access at: http://localhost:8000                       ║"
echo "║  4. Admin panel: http://localhost:8000/admin/              ║"
echo "║                                                              ║"
echo "╚════════════════════════════════════════════════════════════╝"
