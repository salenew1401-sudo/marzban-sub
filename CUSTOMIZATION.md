# 🎨 Customization Guide for Looka Template

This guide explains how to customize the Looka template for your Marzban panel.

## 📝 Placeholders

The template uses the following placeholders that need to be replaced during installation:

### 1. `__BRAND_NAME__`
**Location:** Throughout the template (title, header, etc.)  
**Purpose:** Your brand or service name  
**Example:** `Looka`, `MyVPN`, `FastNet`

```html
<!-- Before -->
<title>{{ user.username }} - __BRAND_NAME__ Subscription</title>
<h1 class="brand-name">__BRAND_NAME__</h1>

<!-- After (example) -->
<title>{{ user.username }} - FastNet Subscription</title>
<h1 class="brand-name">FastNet</h1>
```

### 2. `__SUPPORT_TELEGRAM__`
**Location:** Support links and buttons  
**Purpose:** Your Telegram support contact  
**Example:** `@YourSupport`, `@FastNetSupport`

```html
<!-- Before -->
<a href="https://t.me/__SUPPORT_TELEGRAM__">

<!-- After (example) -->
<a href="https://t.me/@FastNetSupport">
```

### 3. `__CHANNEL_TELEGRAM__`
**Location:** Channel promotion sections  
**Purpose:** Your Telegram news/update channel  
**Example:** `@YourChannel`, `@FastNetNews`

**Note:** Currently, this placeholder is prepared but not actively used in all sections. You can add it manually where needed.

## 🔧 Manual Customization

### Changing Colors

Edit the CSS variables in `index.html`:

```css
:root {
    --purple: #8B5CF6;   /* Primary purple */
    --cyan: #06B6D4;     /* Primary cyan */
    --dark-bg-1: #0F0F1A; /* Dark background 1 */
    --dark-bg-2: #1A1A2E; /* Dark background 2 */
}
```

### Adding Custom Logo

Replace the Shield icon in the header:

```html
<!-- Find this section -->
<div class="w-10 h-10 sm:w-12 sm:h-12 bg-gradient-to-br from-blue-600 to-cyan-500 rounded-2xl flex items-center justify-center shadow-lg shadow-blue-500/25 ring-2 ring-white/10">
    <!-- Replace with your logo -->
    <img src="/path/to/your/logo.svg" alt="Logo" class="w-6 h-6">
</div>
```

### Modifying Fonts

The template uses Vazirmatn for Persian and Inter for English. To change:

```html
<!-- Find and modify -->
<link href="https://fonts.googleapis.com/css2?family=YourFont:wght@...&display=swap" rel="stylesheet">

<!-- Update CSS -->
<style>
body {
    font-family: 'YourFont', 'Vazirmatn', sans-serif;
}
</style>
```

## 🌐 Marzban Template Variables

The template uses these Marzban/Jinja2 variables (DO NOT modify these):

### User Information
- `{{ user.username }}` - Username
- `{{ user.status.value }}` - Account status (active, expired, etc.)
- `{{ user.subscription_url }}` - Subscription link

### Traffic Data
- `{{ user.used_traffic }}` - Used traffic (bytes)
- `{{ user.used_traffic | bytesformat }}` - Formatted used traffic
- `{{ user.data_limit }}` - Total data limit (bytes)
- `{{ user.data_limit | bytesformat }}` - Formatted data limit
- `{{ user.data_limit_reset_strategy.value }}` - Reset strategy

### Time/Expiry
- `{{ user.expire }}` - Expiry timestamp
- `{{ user.expire | datetime }}` - Formatted expiry date

### Configurations
- `{{ user.links }}` - All configuration links (newline-separated)

## 🔍 Testing

After customization, test your template:

1. **Check placeholder replacement:**
   ```bash
   grep -E "__BRAND_NAME__|__SUPPORT_TELEGRAM__|__CHANNEL_TELEGRAM__" /var/lib/marzban/templates/subscription/index.html
   ```
   
   If this returns nothing, all placeholders have been replaced ✅

2. **Verify Marzban variables:**
   ```bash
   grep -E "{{ user\." /var/lib/marzban/templates/subscription/index.html | head -5
   ```
   
   Should show Marzban template variables (these should NOT be replaced)

3. **Test in browser:**
   - Visit your subscription page
   - Check if brand name appears correctly
   - Verify support links work
   - Test responsive design on mobile

## 📱 Adding Channel Section

To add a Telegram channel button, find the support section and add:

```html
<!-- After Support Section -->
<div class="glass-card" style="margin-top: 2rem;">
    <h2 class="card-title">
        <span x-text="$t('telchannel')">Telegram Channel</span>
    </h2>
    <p style="color: rgba(255, 255, 255, 0.7); margin-bottom: 1.5rem;">
        Join our channel for updates and news
    </p>
    <a href="https://t.me/__CHANNEL_TELEGRAM__" class="btn btn-secondary" style="width: 100%;">
        <svg class="icon-sm" viewBox="0 0 24 24" fill="currentColor">
            <path d="M12 2C6.48 2 2 6.48 2 12C2 17.52 6.48 22 12 22C17.52 22 22 17.52 22 12C22 6.48 17.52 2 12 2ZM16.64 16.36C16.49 17.34 15.97 18.97 15.97 18.97C15.97 18.97 15.81 19.43 15.37 19.61C14.93 19.79 14.37 19.57 14.09 19.37C13.81 19.17 11.62 17.78 10.79 17.12C10.57 16.95 10.35 16.61 10.79 16.22C11.85 15.26 13.16 14.07 14.04 13.22C14.4 12.88 14.76 12.16 13.54 13.02L9.82 15.43C9.82 15.43 9.39 15.69 8.59 15.45C7.79 15.21 6.84 14.87 6.84 14.87C6.84 14.87 6.24 14.52 7.03 14.16C8.76 13.36 16.08 10.68 16.08 10.68C16.08 10.68 17.12 10.26 17.12 11.13C17.12 11.55 16.93 13.07 16.64 16.36Z"/>
        </svg>
        <span>Join Channel</span>
    </a>
</div>
```

## 🎯 Best Practices

1. **Always backup before editing:**
   ```bash
   cp /var/lib/marzban/templates/subscription/index.html \
      /var/lib/marzban/templates/subscription/index.html.backup
   ```

2. **Test in development first** if possible

3. **Keep Marzban variables intact** - Never modify `{{ ... }}` expressions

4. **Restart Marzban after changes:**
   ```bash
   marzban restart
   ```

5. **Clear browser cache** after template updates

## 🆘 Troubleshooting

### Template not showing
- Check file permissions: `chmod 644 /var/lib/marzban/templates/subscription/index.html`
- Verify .env configuration
- Check Marzban logs: `marzban logs`

### Placeholders still visible
- Run the install script again
- Manually replace placeholders with `sed`:
  ```bash
  sed -i 's/__BRAND_NAME__/YourBrand/g' /var/lib/marzban/templates/subscription/index.html
  ```

### Styling issues
- Clear browser cache (Ctrl+F5)
- Check if CDN links are accessible
- Verify CSS is not blocked by firewall

## 📚 Additional Resources

- [Marzban Documentation](https://github.com/Gozargah/Marzban)
- [Tailwind CSS Documentation](https://tailwindcss.com/docs)
- [Jinja2 Template Syntax](https://jinja.palletsprojects.com/)

---

**Need help?** Create an issue on [GitHub](https://github.com/salenew1401-sudo/marzban-sub/issues)
