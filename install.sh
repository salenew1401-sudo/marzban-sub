#!/bin/bash

# 🚀 Installation script for Looka Template for Marzban Panel
# This script installs a modern, responsive subscription page template

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "🚀 نصب قالب Looka برای پنل مرزبان"
echo "🚀 Installing Looka Template for Marzban Panel"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""

# Check if running as root
if [ "$EUID" -ne 0 ]; then 
    echo "❌ لطفاً این اسکریپت را با دسترسی root اجرا کنید"
    echo "❌ Please run this script as root"
    echo "   مثال / Example: sudo bash install.sh"
    exit 1
fi

# Get user inputs with Persian and English prompts
echo "📝 لطفاً اطلاعات زیر را وارد کنید:"
echo "📝 Please enter the following information:"
echo ""

read -p "آیدی تلگرام پشتیبانی (مثال: @YourSupport) / Telegram Support ID (e.g., @YourSupport): " SUPPORT_ID
read -p "لینک کانال تلگرام (مثال: @YourChannel) / Telegram Channel Link (e.g., @YourChannel): " CHANNEL_ID  
read -p "نام برند شما (مثال: Looka) / Your Brand Name (e.g., Looka): " BRAND_NAME

# Set defaults if empty
SUPPORT_ID=${SUPPORT_ID:-@Support}
CHANNEL_ID=${CHANNEL_ID:-@Channel}
BRAND_NAME=${BRAND_NAME:-Looka}

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "⚙️  در حال نصب قالب..."
echo "⚙️  Installing template..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Download the template file
echo "📥 دانلود فایل قالب / Downloading template file..."
wget -q --show-progress -O /tmp/index.html https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/index.html

if [ $? -ne 0 ]; then
    echo "❌ خطا در دانلود فایل / Error downloading file"
    exit 1
fi

# Replace placeholders with user input
echo "🔄 شخصی‌سازی قالب / Customizing template..."
sed -i "s/__SUPPORT_TELEGRAM__/$SUPPORT_ID/g" /tmp/index.html
sed -i "s/__CHANNEL_TELEGRAM__/$CHANNEL_ID/g" /tmp/index.html
sed -i "s/__BRAND_NAME__/$BRAND_NAME/g" /tmp/index.html

# Create templates directory if it doesn't exist
echo "📁 ایجاد پوشه‌های مورد نیاز / Creating required directories..."
mkdir -p /var/lib/marzban/templates/subscription/

# Backup existing template if it exists
if [ -f /var/lib/marzban/templates/subscription/index.html ]; then
    echo "💾 پشتیبان‌گیری از قالب قبلی / Backing up previous template..."
    cp /var/lib/marzban/templates/subscription/index.html /var/lib/marzban/templates/subscription/index.html.backup.$(date +%Y%m%d_%H%M%S)
fi

# Copy the template to Marzban directory
echo "📋 کپی فایل قالب / Copying template file..."
cp /tmp/index.html /var/lib/marzban/templates/subscription/

# Configure .env file
echo "⚙️  پیکربندی متغیرهای محیطی / Configuring environment variables..."
if [ -f /opt/marzban/.env ]; then
    # Check if variables already exist
    if grep -q "CUSTOM_TEMPLATES_DIRECTORY" /opt/marzban/.env; then
        echo "✓ CUSTOM_TEMPLATES_DIRECTORY already configured"
    else
        echo 'CUSTOM_TEMPLATES_DIRECTORY="/var/lib/marzban/templates/"' >> /opt/marzban/.env
        echo "✓ CUSTOM_TEMPLATES_DIRECTORY added"
    fi
    
    if grep -q "SUBSCRIPTION_PAGE_TEMPLATE" /opt/marzban/.env; then
        # Update existing value
        sed -i 's|^SUBSCRIPTION_PAGE_TEMPLATE=.*|SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"|' /opt/marzban/.env
        echo "✓ SUBSCRIPTION_PAGE_TEMPLATE updated"
    else
        echo 'SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"' >> /opt/marzban/.env
        echo "✓ SUBSCRIPTION_PAGE_TEMPLATE added"
    fi
else
    echo "⚠️  فایل .env یافت نشد / .env file not found"
    echo "   لطفاً دستی این مقادیر را به /opt/marzban/.env اضافه کنید:"
    echo "   Please manually add these values to /opt/marzban/.env:"
    echo '   CUSTOM_TEMPLATES_DIRECTORY="/var/lib/marzban/templates/"'
    echo '   SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"'
fi

# Clean up
rm -f /tmp/index.html

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "✅ نصب با موفقیت انجام شد!"
echo "✅ Installation completed successfully!"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo ""
echo "📌 اطلاعات شخصی‌سازی شما / Your customization:"
echo "   🏷️  برند / Brand: $BRAND_NAME"
echo "   💬 پشتیبانی / Support: $SUPPORT_ID"
echo "   📢 کانال / Channel: $CHANNEL_ID"
echo ""
echo "🔄 برای اعمال تغییرات، مرزبان را ریستارت کنید:"
echo "🔄 To apply changes, restart Marzban:"
echo ""
echo "   marzban restart"
echo ""
echo "📝 برای بروزرسانی قالب در آینده:"
echo "📝 To update the template in the future:"
echo ""
echo "   bash <(curl -sL https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/install.sh)"
echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
