[WIP] Create new subscription page template for Barzban panel #2
Started
16 minutes ago
·
salenew1401-sudo/marzban-sub
main
copilot/create-new-subscription-page
Summary
1 session
· 1 premium request
· Last updated 16 minutes ago
📋 Plan: Create Modern Looka Template for Marzban
Analysis Phase

Explore existing repository structure

Clone and analyze React template source (template-gernator)

Review existing index.html implementation

Understand Marzban template variables (Jinja2)
Implementation Phase

Create install.sh script with interactive installation

Bilingual prompts (Persian/English)

Automatic backup of existing templates

Environment variable configuration

Placeholder replacement for brand, support, and channel

Syntax validation passed ✅

Create comprehensive README.md

Bilingual documentation (Persian/English)

Installation instructions (automatic and manual)

Update instructions

Customization guide

Troubleshooting section

Screenshots section

Update existing index.html with placeholders

Add __BRAND_NAME__ placeholder in title and header

Add __SUPPORT_TELEGRAM__ placeholder for support links (2 locations)

Update HTML lang attribute to "fa" with RTL direction

Verified all Marzban template variables are intact ✅

Create CUSTOMIZATION.md - Detailed customization guide

Placeholder documentation

Manual customization instructions

Marzban variables reference

Testing procedures

Troubleshooting tips

Update .gitignore to exclude backup files

Security review with CodeQL

Final validation and code review
Files Created/Modified
✅ install.sh - Interactive installation script (tested)
✅ README.md - Comprehensive documentation
✅ index.html - Updated with placeholders (variables verified)
✅ CUSTOMIZATION.md - Detailed customization guide
✅ .gitignore - Updated to exclude backups
⏳ Security scan pending
Original prompt
This pull request was created as a result of the following prompt from Copilot chat.

🎯 هدف اصلی
ایجاد یک قالب صفحه اشتراک (Subscription Page) کاملاً جدید و مدرن برای پنل مرزبان با طراحی حرفه‌ای.

📦 منبع طراحی
طراحی فرانت از این پروژه React گرفته شود و به HTML/CSS/JS خالص تبدیل شود:
https://github.com/tawanamohammadi/template-gernator

کامپوننت‌های موجود در پروژه React:
App.tsx - کامپوننت اصلی با هدر Looka و تم روشن/تاریک
HeroSection.tsx - بخش معرفی بالای صفحه
UsageSection.tsx - نمایش مصرف ترافیک با چارت
ConfigList.tsx - لیست کانفیگ‌ها با کپی و QR Code
AppGuide.tsx - راهنمای دانلود اپلیکیشن‌ها (iOS, Android, Windows)
FeaturesSection.tsx - ویژگی‌های سرویس
FAQSection.tsx - سوالات متداول
SupportFooter.tsx - فوتر با لینک پشتیبانی تلگرام
ProfileModal.tsx - مودال پروفایل کاربر
QRCodeModal.tsx - مودال QR Code
ThemeToggle.tsx - سوییچ تم روشن/تاریک
Toast.tsx - نوتیفیکیشن کپی
ویژگی‌های طراحی:
🎨 Glassmorphism با کارت‌های شیشه‌ای
🌙 تم روشن و تاریک
✨ انیمیشن‌های نرم و حرفه‌ای
📊 نمایش مصرف با Progress/Chart
📱 کاملاً ریسپانسیو
🏳️ پرچم کشورها برای سرورها
📋 فایل‌های مورد نیاز:
1️⃣ فایل index.html جدید
یک فایل HTML کامل که:

طراحی مشابه پروژه React را داشته باشد
از Tailwind CDN استفاده کند
فونت Vazirmatn برای فارسی
تمام CSS و JS به صورت inline
Template Variables مرزبان (Jinja2) برای دیتا:
<!-- متغیرهای مرزبان که باید استفاده شوند -->
{{ user.username }}
{{ user.used_traffic | filesizeformat }}
{{ user.data_limit | filesizeformat }}
{{ user.expire }}
{{ user.status }}
{{ sub_url }}

<!-- برای کانفیگ‌ها -->
{% for link in links %}
  {{ link.remark }}
  {{ link.url }}
{% endfor %}
2️⃣ اسکریپت نصب install.sh
#!/bin/bash
# اسکریپت نصب قالب Looka برای مرزبان

echo "🚀 نصب قالب Looka برای مرزبان"
echo "================================"

# سوالات
read -p "آیدی تلگرام پشتیبانی (مثال: @Support): " SUPPORT_ID
read -p "لینک چنل تلگرام (مثال: @Channel): " CHANNEL_ID  
read -p "نام برند شما (مثال: Looka): " BRAND_NAME

# دانلود فایل
wget -q -O /tmp/index.html https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/index.html

# جایگزینی مقادیر
sed -i "s/__SUPPORT_TELEGRAM__/$SUPPORT_ID/g" /tmp/index.html
sed -i "s/__CHANNEL_TELEGRAM__/$CHANNEL_ID/g" /tmp/index.html
sed -i "s/__BRAND_NAME__/$BRAND_NAME/g" /tmp/index.html

# کپی به مسیر مرزبان
mkdir -p /var/lib/marzban/templates/subscription/
cp /tmp/index.html /var/lib/marzban/templates/subscription/

# تنظیم env
grep -q "CUSTOM_TEMPLATES_DIRECTORY" /opt/marzban/.env || echo 'CUSTOM_TEMPLATES_DIRECTORY="/var/lib/marzban/templates/"' >> /opt/marzban/.env
grep -q "SUBSCRIPTION_PAGE_TEMPLATE" /opt/marzban/.env || echo 'SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"' >> /opt/marzban/.env

echo "✅ نصب با موفقیت انجام شد!"
echo "🔄 لطفاً مرزبان را ریستارت کنید: marzban restart"
3️⃣ بروزرسانی README.md
README کامل با:

معرفی پروژه (فارسی + انگلیسی)
اسکرین‌شات
دستور نصب یک خطی
دستور بروزرسانی
لیست ویژگی‌ها
شخصی‌سازی
🎨 جزئیات طراحی:
رنگ‌بندی:
Primary: آبی (#3b82f6) و سایان (#06b6d4)
Background Dark: #020617, #0f172a, #1e293b
Background Light: #f8fafc, #f1f5f9
Accent: سبز (#10b981), بنفش (#8b5cf6)
ساختار صفحه:
هدر: لوگو + نام برند + دکمه پروفایل + تم سوییچ
Hero Section: پیام خوش‌آمدگویی
Usage Section: نمایش مصرف با Progress Bar زیبا
Config List: لیست سرورها با پرچم + کپی + QR
App Guide: تب‌های iOS/Android/Windows برای دانلود اپ
Features: ویژگی‌های سرویس
FAQ: سوالات متداول (آکاردئون)
Footer: لینک پشتیبانی تلگرام + کپی‌رایت
Placeholder ها:
__BRAND_NAME__ → نام برند
__SUPPORT_TELEGRAM__ → آیدی پشتیبانی
__CHANNEL_TELEGRAM__ → لینک چنل
⚠️ نکات بسیار مهم:
Template Variables مرزبان حتماً درست باشند - این حیاتی است!
طراحی باید دقیقاً مثل پروژه React باشد - کیفیت افت نکند
ریسپانسیو باشد - موبایل و دسکتاپ
سبک باشد - از CDN استفاده شود
کد تمیز و خوانا - قابل نگهداری
📁 ساختار نهایی ریپازیتوری:
marzban-sub/
├── index.html          ← فایل اصلی قالب (جدید و مدرن)
├── install.sh          ← اسکریپت نصب تعاملی
├── README.md           ← راهنمای کامل
├── LICENSE             ← لایسنس
└── preview.png         ← اسکرین‌شات (اختیاری)
🔗 لینک‌های مرجع:
پروژه React منبع: https://github.com/tawanamohammadi/template-gernator
مستندات مرزبان: https://github.com/Gozargah/Marzban
✨ Let Copilot coding agent set things up for you — coding agent works faster and does higher quality work when set up for your repo.
