#!/bin/bash

# Setup and Deploy Script for Healthy Smile Rome
# Run this script to prepare and push to GitHub

echo "🚀 Setting up Healthy Smile Rome for deployment..."

# Check if git is initialized
if [ ! -d ".git" ]; then
    echo "Initializing Git repository..."
    git init
fi

# Check if git user is configured
if ! git config user.name &> /dev/null; then
    echo "⚠️  Git user not configured. Please run:"
    echo "   git config --global user.name 'Your Name'"
    echo "   git config --global user.email 'your.email@example.com'"
    echo ""
    read -p "Do you want to configure git now? (y/n): " -n 1 -r
    echo
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        read -p "Enter your name: " git_name
        read -p "Enter your email: " git_email
        git config user.name "$git_name"
        git config user.email "$git_email"
    else
        echo "Please configure git and run this script again."
        exit 1
    fi
fi

# Add all files
echo "Adding files to git..."
git add .

# Check if there are changes to commit
if git diff --cached --quiet; then
    echo "No changes to commit."
else
    echo "Creating commit..."
    git commit -m "Initial commit: Complete Healthy Smile Rome dental clinic application"
fi

# Check if remote exists
if ! git remote | grep -q "^origin$"; then
    echo ""
    echo "📦 Next steps to push to GitHub:"
    echo "1. Create a new repository on GitHub: https://github.com/new"
    echo "2. DO NOT initialize with README, .gitignore, or license"
    echo "3. Copy the repository URL"
    echo "4. Run these commands:"
    echo ""
    echo "   git remote add origin https://github.com/YOUR_USERNAME/healthy-smile-rome.git"
    echo "   git branch -M main"
    echo "   git push -u origin main"
    echo ""
else
    echo "Remote 'origin' already exists."
    echo "To push to GitHub, run:"
    echo "   git push -u origin main"
fi

echo ""
echo "✅ Setup complete!"
echo ""
echo "📖 For detailed deployment instructions, see: DEPLOY_TO_GITHUB_VERCEL.md"

