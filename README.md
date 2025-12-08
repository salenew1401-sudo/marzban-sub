# 🚀 Marzban Subscription Template - Looka Design

<p align="center">
  <img src="./PreviewTemplate.png" alt="Looka Template Preview" width="800"/>
</p>

<div align="center">

[![GitHub stars](https://img.shields.io/github/stars/salenew1401-sudo/marzban-sub?style=social)](https://github.com/salenew1401-sudo/marzban-sub/stargazers)
[![GitHub forks](https://img.shields.io/github/forks/salenew1401-sudo/marzban-sub?style=social)](https://github.com/salenew1401-sudo/marzban-sub/network/members)
[![GitHub issues](https://img.shields.io/github/issues/salenew1401-sudo/marzban-sub)](https://github.com/salenew1401-sudo/marzban-sub/issues)
[![License](https://img.shields.io/github/license/salenew1401-sudo/marzban-sub)](./LICENSE)

</div>

---

## 📖 فارسی | English

- [فارسی (Persian)](#-توضیحات-فارسی)
- [English](#-english-description)

---

## 🇮🇷 توضیحات فارسی

### 📋 درباره پروژه

یک قالب مدرن و حرفه‌ای برای صفحه اشتراک پنل مرزبان با طراحی Glassmorphism و امکانات پیشرفته.

### ✨ ویژگی‌ها

- 🎨 **طراحی Glassmorphism** - کارت‌های شیشه‌ای زیبا و مدرن
- 🌙 **تم روشن/تاریک** - امکان تغییر تم به صورت داینامیک
- 📊 **نمایش مصرف پیشرفته** - چارت و پروگرس بار برای نمایش ترافیک مصرفی
- 📱 **کاملاً ریسپانسیو** - بهینه شده برای موبایل، تبلت و دسکتاپ
- 🏳️ **پرچم کشورها** - نمایش پرچم برای هر سرور
- 📲 **QR Code** - امکان نمایش QR Code برای هر کانفیگ
- 🔄 **کپی سریع** - کپی کردن کانفیگ‌ها با یک کلیک
- 📱 **راهنمای دانلود اپلیکیشن** - راهنمای کامل برای iOS، Android و Windows
- 🔐 **امن و بهینه** - استفاده از بهترین شیوه‌های امنیتی
- 🎯 **بهینه‌سازی SEO** - بهینه شده برای موتورهای جستجو
- ⚡ **سریع و سبک** - استفاده از CDN برای بارگذاری سریع

### 📦 نصب سریع

#### روش ۱: نصب خودکار (پیشنهادی)

```bash
sudo bash <(curl -sL https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/install.sh)
```

اسکریپت به صورت تعاملی اطلاعات زیر را از شما درخواست می‌کند:
- **آیدی تلگرام پشتیبانی** (مثال: `@YourSupport`)
- **لینک کانال تلگرام** (مثال: `@YourChannel`)
- **نام برند** (مثال: `Looka`)

#### روش ۲: نصب دستی

۱. دانلود فایل قالب:

```bash
sudo wget -N -P /var/lib/marzban/templates/subscription/ https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/index.html
```

۲. ویرایش فایل برای شخصی‌سازی:

```bash
sudo nano /var/lib/marzban/templates/subscription/index.html
```

جایگزینی موارد زیر:
- `__BRAND_NAME__` → نام برند شما
- `__SUPPORT_TELEGRAM__` → آیدی تلگرام پشتیبانی
- `__CHANNEL_TELEGRAM__` → لینک کانال تلگرام

۳. تنظیم فایل `.env`:

```bash
echo 'CUSTOM_TEMPLATES_DIRECTORY="/var/lib/marzban/templates/"' | sudo tee -a /opt/marzban/.env
echo 'SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"' | sudo tee -a /opt/marzban/.env
```

یا به صورت دستی خطوط زیر را به `/opt/marzban/.env` اضافه کنید:

```env
CUSTOM_TEMPLATES_DIRECTORY="/var/lib/marzban/templates/"
SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"
```

۴. ریستارت مرزبان:

```bash
sudo marzban restart
```

### 🔄 بروزرسانی

برای بروزرسانی قالب، مرحله ۱ نصب را دوباره اجرا کنید:

```bash
sudo bash <(curl -sL https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/install.sh)
```

یا به صورت دستی فایل را دوباره دانلود کنید.

### 🎨 شخصی‌سازی پیشرفته

#### تغییر رنگ‌های قالب

فایل `index.html` را ویرایش کرده و در بخش `<style>` رنگ‌های مورد نظر را تغییر دهید:

```css
:root {
    --blue-600: #3b82f6;    /* آبی اصلی */
    --cyan-500: #06b6d4;    /* سیان */
    --indigo-600: #4f46e5;  /* بنفش */
}
```

#### افزودن لوگوی سفارشی

می‌توانید لوگوی Shield در Header را با لوگوی خود جایگزین کنید:

```html
<div class="w-10 h-10 sm:w-12 sm:h-12 bg-gradient-to-br from-blue-600 to-cyan-500 rounded-2xl flex items-center justify-center shadow-lg shadow-blue-500/25 ring-2 ring-white/10">
    <!-- SVG لوگوی شما اینجا -->
    <img src="YOUR_LOGO_URL" alt="Logo" class="w-6 h-6 sm:w-7 sm:h-7">
</div>
```

### 🛠️ پشتیبانی و مشکلات

اگر با مشکلی مواجه شدید:

1. **بررسی لاگ‌های مرزبان:**
   ```bash
   marzban logs
   ```

2. **بررسی دسترسی‌های فایل:**
   ```bash
   ls -la /var/lib/marzban/templates/subscription/
   ```

3. **ایجاد Issue** در [GitHub Issues](https://github.com/salenew1401-sudo/marzban-sub/issues)

### 📸 اسکرینشات‌ها

<details>
<summary>مشاهده اسکرینشات‌های بیشتر</summary>

#### تم روشن
![Light Theme](./1.jpg)

#### تم تاریک
![Dark Theme](./2.jpg)

</details>

### 🙏 تشکر و قدردانی

این پروژه با الهام از:
- [Marzban Panel](https://github.com/Gozargah/Marzban) - پنل مدیریت
- [Template Generator](https://github.com/tawanamohammadi/template-gernator) - طراحی اولیه React

### 📄 لایسنس

این پروژه تحت لایسنس MIT منتشر شده است. برای اطلاعات بیشتر فایل [LICENSE](./LICENSE) را مشاهده کنید.

---

## 🇬🇧 English Description

### 📋 About

A modern and professional subscription page template for Marzban panel with Glassmorphism design and advanced features.

### ✨ Features

- 🎨 **Glassmorphism Design** - Beautiful modern glass-style cards
- 🌙 **Light/Dark Theme** - Dynamic theme switching capability
- 📊 **Advanced Usage Display** - Charts and progress bars for traffic monitoring
- 📱 **Fully Responsive** - Optimized for mobile, tablet, and desktop
- 🏳️ **Country Flags** - Display flags for each server
- 📲 **QR Code** - Show QR code for each configuration
- 🔄 **Quick Copy** - Copy configs with one click
- 📱 **App Download Guide** - Complete guide for iOS, Android, and Windows
- 🔐 **Secure & Optimized** - Following best security practices
- 🎯 **SEO Optimized** - Optimized for search engines
- ⚡ **Fast & Lightweight** - Using CDN for fast loading

### 📦 Quick Installation

#### Method 1: Automatic Installation (Recommended)

```bash
sudo bash <(curl -sL https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/install.sh)
```

The script will interactively ask for:
- **Telegram Support ID** (e.g., `@YourSupport`)
- **Telegram Channel Link** (e.g., `@YourChannel`)
- **Brand Name** (e.g., `Looka`)

#### Method 2: Manual Installation

1. Download the template file:

```bash
sudo wget -N -P /var/lib/marzban/templates/subscription/ https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/index.html
```

2. Edit the file for customization:

```bash
sudo nano /var/lib/marzban/templates/subscription/index.html
```

Replace these placeholders:
- `__BRAND_NAME__` → Your brand name
- `__SUPPORT_TELEGRAM__` → Telegram support ID
- `__CHANNEL_TELEGRAM__` → Telegram channel link

3. Configure `.env` file:

```bash
echo 'CUSTOM_TEMPLATES_DIRECTORY="/var/lib/marzban/templates/"' | sudo tee -a /opt/marzban/.env
echo 'SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"' | sudo tee -a /opt/marzban/.env
```

Or manually add to `/opt/marzban/.env`:

```env
CUSTOM_TEMPLATES_DIRECTORY="/var/lib/marzban/templates/"
SUBSCRIPTION_PAGE_TEMPLATE="subscription/index.html"
```

4. Restart Marzban:

```bash
sudo marzban restart
```

### 🔄 Update

To update the template, re-run installation step 1:

```bash
sudo bash <(curl -sL https://raw.githubusercontent.com/salenew1401-sudo/marzban-sub/main/install.sh)
```

Or manually download the file again.

### 🎨 Advanced Customization

#### Change Template Colors

Edit `index.html` and modify colors in the `<style>` section:

```css
:root {
    --blue-600: #3b82f6;    /* Primary blue */
    --cyan-500: #06b6d4;    /* Cyan */
    --indigo-600: #4f46e5;  /* Purple */
}
```

#### Add Custom Logo

You can replace the Shield logo in the Header with your own:

```html
<div class="w-10 h-10 sm:w-12 sm:h-12 bg-gradient-to-br from-blue-600 to-cyan-500 rounded-2xl flex items-center justify-center shadow-lg shadow-blue-500/25 ring-2 ring-white/10">
    <!-- Your logo SVG here -->
    <img src="YOUR_LOGO_URL" alt="Logo" class="w-6 h-6 sm:w-7 sm:h-7">
</div>
```

### 🛠️ Support & Issues

If you encounter any problems:

1. **Check Marzban logs:**
   ```bash
   marzban logs
   ```

2. **Check file permissions:**
   ```bash
   ls -la /var/lib/marzban/templates/subscription/
   ```

3. **Create an Issue** at [GitHub Issues](https://github.com/salenew1401-sudo/marzban-sub/issues)

### 📸 Screenshots

<details>
<summary>View more screenshots</summary>

#### Light Theme
![Light Theme](./1.jpg)

#### Dark Theme
![Dark Theme](./2.jpg)

</details>

### 🙏 Acknowledgments

This project is inspired by:
- [Marzban Panel](https://github.com/Gozargah/Marzban) - Management panel
- [Template Generator](https://github.com/tawanamohammadi/template-gernator) - Initial React design

### 📄 License

This project is released under the MIT License. See [LICENSE](./LICENSE) file for more information.

---

<div align="center">

**⭐ If you like this project, please give it a star!**

**Made with ❤️ for the Marzban community**

</div>
