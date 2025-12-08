#!/bin/bash

# 🚀 Installation script for Looka Template for Marzban Panel
# This script installs a modern, responsive subscription page template

# Configuration
readonly MIN_FILE_SIZE=102400      # 100KB minimum
readonly MAX_FILE_SIZE=10485760    # 10MB maximum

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

# Function to sanitize input for sed
sanitize_for_sed() {
    # Escape special characters for sed: / \ & @ and newlines
    echo "$1" | sed 's/[\/&\\@]/\\&/g'
}

# Function to validate Telegram ID
validate_telegram_id() {
    local id="$1"
    # Check if it starts with @ and the username part is 5-32 characters (letters, numbers, underscore)
    if [[ "$id" =~ ^@[a-zA-Z0-9_]{5,32}$ ]]; then
        return 0
    else
        return 1
    fi
}

# Function to strip @ from Telegram ID for URL
strip_at_symbol() {
    echo "$1" | sed 's/^@//'
}

# Get user inputs with Persian and English prompts
echo "📝 لطفاً اطلاعات زیر را وارد کنید:"
echo "📝 Please enter the following information:"
echo ""

# Get and validate Telegram Support ID
while true; do
    read -p "آیدی تلگرام پشتیبانی (مثال: @YourSupport) / Telegram Support ID (e.g., @YourSupport): " SUPPORT_ID
    SUPPORT_ID=${SUPPORT_ID:-@Support}
    
    if validate_telegram_id "$SUPPORT_ID"; then
        break
    else
        echo "⚠️  فرمت نامعتبر! آیدی باید با @ شروع شود و بین 5 تا 32 کاراکتر باشد"
        echo "⚠️  Invalid format! ID must start with @ and be 5-32 characters long"
        echo ""
    fi
done

# Get Brand Name
read -p "نام برند شما (مثال: Looka) / Your Brand Name (e.g., Looka): " BRAND_NAME
BRAND_NAME=${BRAND_NAME:-Looka}

# Strip @ from Telegram ID for URL (Telegram URLs don't include @)
SUPPORT_ID_URL=$(strip_at_symbol "$SUPPORT_ID")

# Sanitize inputs for sed
SUPPORT_ID_URL_SAFE=$(sanitize_for_sed "$SUPPORT_ID_URL")
BRAND_NAME_SAFE=$(sanitize_for_sed "$BRAND_NAME")

echo ""
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "⚙️  در حال نصب قالب..."
echo "⚙️  Installing template..."
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

# Download the template file
echo "📥 دانلود فایل قالب / Downloading template file..."

# Use HTTPS with certificate verification (modern wget uses secure protocols by default)
if ! wget --https-only -q --show-progress -O /tmp/index.html.download https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/index.html; then
    echo "❌ خطا در دانلود فایل / Error downloading file"
    rm -f /tmp/index.html.download
    exit 1
fi

# File validation
echo "🔍 اعتبارسنجی فایل / Validating file..."

# Check if it's an HTML file
if ! head -n 1 /tmp/index.html.download | grep -q "<!DOCTYPE html>"; then
    echo "❌ فایل دانلود شده معتبر نیست / Downloaded file is not valid HTML"
    rm -f /tmp/index.html.download
    exit 1
fi

# Check file size (should be reasonable)
# Uses stat -f (BSD/macOS) or stat -c (Linux) for cross-platform compatibility
file_size=$(stat -f%z "/tmp/index.html.download" 2>/dev/null || stat -c%s "/tmp/index.html.download" 2>/dev/null)
if [ "$file_size" -lt "$MIN_FILE_SIZE" ] || [ "$file_size" -gt "$MAX_FILE_SIZE" ]; then
    echo "❌ اندازه فایل غیرعادی است / File size is abnormal (${file_size} bytes)"
    rm -f /tmp/index.html.download
    exit 1
fi

# Check if template contains expected placeholders
if ! grep -q "__BRAND_NAME__" /tmp/index.html.download || ! grep -q "__SUPPORT_TELEGRAM__" /tmp/index.html.download; then
    echo "❌ فایل دانلود شده فاقد placeholderهای مورد نیاز است / Downloaded file missing required placeholders"
    rm -f /tmp/index.html.download
    exit 1
fi

# Check if file contains Marzban template variables
if ! grep -q "{{ user.username }}" /tmp/index.html.download; then
    echo "❌ فایل دانلود شده فاقد متغیرهای مرزبان است / Downloaded file missing Marzban variables"
    rm -f /tmp/index.html.download
    exit 1
fi

echo "✅ فایل معتبر است / File is valid"

# Move to final location after validation
mv /tmp/index.html.download /tmp/index.html

# Replace placeholders with user input (using safe delimiters)
echo "🔄 شخصی‌سازی قالب / Customizing template..."
sed -i "s|__SUPPORT_TELEGRAM__|$SUPPORT_ID_URL_SAFE|g" /tmp/index.html
sed -i "s|__BRAND_NAME__|$BRAND_NAME_SAFE|g" /tmp/index.html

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
