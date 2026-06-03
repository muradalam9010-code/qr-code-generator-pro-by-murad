#!/bin/bash
# Deploy to Heroku
# Make sure you have Heroku CLI installed: https://devcenter.heroku.com/articles/heroku-cli

set -e

echo "Deploying to Heroku..."
echo ""

# Login to Heroku
echo "Step 1: Logging in to Heroku..."
heroku login

# Create app
echo "Step 2: Creating Heroku app..."
read -p "Enter app name (e.g., my-qr-generator): " APP_NAME
heroku create $APP_NAME

# Add PostgreSQL addon
echo "Step 3: Adding PostgreSQL database..."
heroku addons:create heroku-postgresql:hobby-dev --app $APP_NAME

# Set environment variables
echo "Step 4: Setting environment variables..."
heroku config:set FLASK_ENV=production --app $APP_NAME
heroku config:set SECRET_KEY=$(python -c 'import secrets; print(secrets.token_hex(32))') --app $APP_NAME

# Create Procfile
echo "web: gunicorn app:app" > Procfile

# Create runtime.txt
echo "python-3.11.0" > runtime.txt

# Deploy
echo "Step 5: Deploying application..."
git init
git add .
git commit -m "Initial commit"
git push heroku main

echo ""
echo "✓ Deployment complete!"
echo "Your app is live at: https://$APP_NAME.herokuapp.com"
echo ""
echo "View logs with: heroku logs --tail --app $APP_NAME"
