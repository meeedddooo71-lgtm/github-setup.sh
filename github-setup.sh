#!/bin/bash

# ═══════════════════════════════════════════════════════════
#  🚀 دليل رفع Discord Voice Bots على GitHub و Render
# ═══════════════════════════════════════════════════════════

echo "═══════════════════════════════════════════════════════════"
echo "  📦 الخطوة 1: تحضير المشروع"
echo "═══════════════════════════════════════════════════════════"

# أولاً: تأكد من أن المجلدات موجودة
echo "✓ التحقق من بنية المشروع..."

if [ ! -d "src" ]; then
    echo "❌ مجلد src غير موجود! شغل setup.sh أولاً"
    exit 1
fi

echo "✅ المشروع جاهز"

# ═══════════════════════════════════════════════════════════
echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  📝 الخطوة 2: إنشاء ملفات Git"
echo "═══════════════════════════════════════════════════════════"

# إنشاء .gitignore
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
package-lock.json

# Environment variables
.env

# Logs
*.log
npm-debug.log*

# OS
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/

# Replit specific
.replit
.upm/
replit.nix
EOF

echo "✅ تم إنشاء .gitignore"

# ═══════════════════════════════════════════════════════════
echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  🎯 الخطوة 3: إنشاء README.md"
echo "═══════════════════════════════════════════════════════════"

cat > README.md << 'EOF'
# 🎵 Discord Voice Bots System

نظام متكامل يحتوي على **3 بوتات ديسكورد صوتية** مع لوحة تحكم ويب!

## ✨ المميزات

- 🎵 **3 بوتات صوتية** في مشروع واحد
- 🎮 **نظام تحكم متقدم** - شخص واحد فقط يتحكم
- 🌐 **لوحة تحكم ويب** بتصميم رائع
- 🔒 **حماية الغرف الصوتية**
- 🎛️ **أزرار تفاعلية**
- 📋 **قوائم انتظار** لكل بوت
- 🔊 **التحكم في الصوت** والتكرار
- 🎯 **Slash Commands**

## 🚀 التثبيت والتشغيل

### المتطلبات:
- Node.js 18+
- 3 Discord Bots
- Discord Server

### الخطوات:

```bash
# 1. تثبيت المكتبات
npm install

# 2. إنشاء ملف .env
cp .env.example .env

# 3. تعديل .env وإضافة التوكنات
# أضف توكنات البوتات الثلاثة و Guild ID

# 4. تشغيل البوتات
npm start
```

## ⚙️ إعداد .env

```env
BOT1_TOKEN=your_bot1_token_here
BOT1_CLIENT_ID=your_bot1_client_id

BOT2_TOKEN=your_bot2_token_here
BOT2_CLIENT_ID=your_bot2_client_id

BOT3_TOKEN=your_bot3_token_here
BOT3_CLIENT_ID=your_bot3_client_id

GUILD_ID=your_server_id

# اختياري
SETUP_ROLE_ID=role_id_for_setup_command
BOT1_VOICE_CHANNEL=voice_channel_id_for_bot1
BOT2_VOICE_CHANNEL=voice_channel_id_for_bot2
BOT3_VOICE_CHANNEL=voice_channel_id_for_bot3

DASHBOARD_PORT=3000
```

## 📋 الأوامر

- `/setup` - إعداد لوحة التحكم (يحتاج صلاحيات)
- `/play <query>` - تشغيل أغنية من اسم أو رابط

## 🎮 الأزرار

- 🎤 **أخذ التحكم** - للحصول على صلاحية التحكم
- 🚪 **تحرير التحكم** - لتحرير الصلاحية
- ▶️ **تشغيل** - استئناف التشغيل
- ⏸️ **إيقاف** - إيقاف مؤقت
- ⏭️ **تخطي** - تخطي الأغنية
- ⏹️ **إيقاف تام** - إيقاف كل شيء
- 🔁 **تكرار** - تفعيل/إلغاء التكرار
- 📋 **القائمة** - عرض قائمة الانتظار

## 🌐 لوحة التحكم

بعد التشغيل، افتح: `http://localhost:3000`

## 🚀 Deploy على Render.com

1. رفع المشروع على GitHub
2. إنشاء Web Service على Render
3. ربطه بـ GitHub repository
4. إضافة Environment Variables
5. Deploy!

## 🔧 إعدادات Discord Developer Portal

تأكد من تفعيل في تبويب Bot:
- ✅ Presence Intent
- ✅ Server Members Intent
- ✅ Message Content Intent

## 📦 المكتبات المستخدمة

- discord.js - للتعامل مع Discord API
- @discordjs/voice - للصوتيات
- play-dl - لتشغيل الموسيقى من YouTube/SoundCloud
- express - للوحة التحكم
- ejs - لقوالب HTML

## 🆘 حل المشاكل

### البوت لا يظهر online:
- تحقق من التوكنات في .env
- تأكد من تفعيل Intents

### الأوامر لا تظهر:
- انتظر دقيقة بعد التشغيل
- تحقق من Guild ID صحيح

### خطأ في التشغيل:
- تأكد من تثبيت المكتبات: `npm install`
- تحقق من Node.js version: `node -v` (يجب 18+)

## 📝 License

MIT License

## 👨‍💻 المطور

صنع بـ ❤️ للمجتمع العربي

---

⭐ إذا أعجبك المشروع، لا تنسى النجمة على GitHub!
EOF

echo "✅ تم إنشاء README.md"

# ═══════════════════════════════════════════════════════════
echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  🔧 الخطوة 4: تحضير للـ Production"
echo "═══════════════════════════════════════════════════════════"

# التأكد من أن package.json يحتوي على start script
echo "✓ التحقق من package.json..."

if [ -f "package.json" ]; then
    echo "✅ package.json موجود"
else
    echo "❌ package.json غير موجود!"
    exit 1
fi

# إنشاء .env.example إن لم يكن موجود
if [ ! -f ".env.example" ]; then
    cat > .env.example << 'EOF'
BOT1_TOKEN=
BOT1_CLIENT_ID=

BOT2_TOKEN=
BOT2_CLIENT_ID=

BOT3_TOKEN=
BOT3_CLIENT_ID=

GUILD_ID=

SETUP_ROLE_ID=
BOT1_VOICE_CHANNEL=
BOT2_VOICE_CHANNEL=
BOT3_VOICE_CHANNEL=

DASHBOARD_PORT=3000
EOF
    echo "✅ تم إنشاء .env.example"
fi

# ═══════════════════════════════════════════════════════════
echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  📤 الخطوة 5: رفع على Git"
echo "═══════════════════════════════════════════════════════════"

# تهيئة Git
if [ ! -d ".git" ]; then
    echo "✓ تهيئة Git repository..."
    git init
    echo "✅ تم تهيئة Git"
else
    echo "✅ Git repository موجود بالفعل"
fi

# إضافة الملفات
echo "✓ إضافة الملفات..."
git add .

# Commit
echo "✓ إنشاء commit..."
git commit -m "Initial commit: Discord Voice Bots System

- 3 voice bots in one project
- Advanced control panel
- Web dashboard
- Voice channel protection
- Interactive buttons
- Queue system"

echo "✅ تم إنشاء commit"

# ═══════════════════════════════════════════════════════════
echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  🌐 الخطوة 6: رفع على GitHub"
echo "═══════════════════════════════════════════════════════════"

echo ""
echo "الآن اتبع هذه الخطوات:"
echo ""
echo "1️⃣  اذهب إلى: https://github.com/new"
echo ""
echo "2️⃣  أنشئ repository جديد:"
echo "    - Repository name: discord-voice-bots"
echo "    - Description: 3 Discord Voice Bots with Dashboard"
echo "    - Public أو Private (اختر ما تريد)"
echo "    - ❌ لا تضف README أو .gitignore (موجودين بالفعل)"
echo "    - اضغط 'Create repository'"
echo ""
echo "3️⃣  بعد إنشاء الـ repository، نفذ الأوامر التالية:"
echo ""
echo "    في Terminal/Shell هنا في Replit:"
echo ""
read -p "    أدخل username الخاص بك على GitHub: " github_username
read -p "    أدخل اسم الـ repository (discord-voice-bots): " repo_name
repo_name=${repo_name:-discord-voice-bots}

echo ""
echo "✓ إضافة remote..."
git remote add origin https://github.com/${github_username}/${repo_name}.git

echo ""
echo "✓ تغيير اسم الـ branch إلى main..."
git branch -M main

echo ""
echo "📤 الآن نفذ هذا الأمر للرفع على GitHub:"
echo ""
echo "    git push -u origin main"
echo ""
echo "سيطلب منك username و password (أو Personal Access Token)"
echo ""
echo "💡 نصيحة: إذا طلب password، استخدم Personal Access Token من:"
echo "   https://github.com/settings/tokens"
echo ""

# ═══════════════════════════════════════════════════════════
echo ""
echo "═══════════════════════════════════════════════════════════"
echo "  🚀 الخطوة 7: Deploy على Render.com"
echo "═══════════════════════════════════════════════════════════"

cat << 'EOF'

بعد رفع المشروع على GitHub، اتبع هذه الخطوات:

1️⃣  اذهب إلى: https://render.com

2️⃣  اضغط "Get Started" أو "Sign Up"

3️⃣  سجل دخول بحساب GitHub

4️⃣  من Dashboard، اضغط "New +" → "Web Service"

5️⃣  اختر repository: discord-voice-bots

6️⃣  إعدادات Web Service:
    - Name: discord-voice-bots
    - Region: اختر الأقرب
    - Branch: main
    - Runtime: Node
    - Build Command: npm install
    - Start Command: npm start
    - Plan: Free

7️⃣  في قسم "Environment Variables"، أضف:
    
    BOT1_TOKEN = توكن_البوت_الأول
    BOT1_CLIENT_ID = ايدي_البوت_الأول
    
    BOT2_TOKEN = توكن_البوت_الثاني
    BOT2_CLIENT_ID = ايدي_البوت_الثاني
    
    BOT3_TOKEN = توكن_البوت_الثالث
    BOT3_CLIENT_ID = ايدي_البوت_الثالث
    
    GUILD_ID = ايدي_السيرفر
    
    DASHBOARD_PORT = 3000

8️⃣  اضغط "Create Web Service"

9️⃣  انتظر 2-3 دقائق للـ build

🔟  ✅ تم! البوتات تعمل الآن 24/7

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

📊 مراقبة البوتات:
   - شاهد Logs في Render Dashboard
   - لوحة التحكم: https://your-app.onrender.com

🔄 تحديث البوتات:
   - عدل الكود محلياً
   - git add .
   - git commit -m "Update"
   - git push
   - Render سيعمل deploy تلقائياً!

━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

✅ تم بنجاح! البوتات جاهزة للعمل!

EOF

echo "═══════════════════════════════════════════════════════════"
echo "  ✨ اكتمل! المشروع جاهز للرفع"
echo "═══════════════════════════════════════════════════════════"
echo ""
echo "📝 الملفات المُنشأة:"
echo "   ✓ .gitignore"
echo "   ✓ README.md"
echo "   ✓ .env.example"
echo "   ✓ Git repository"
echo ""
echo "📤 الخطوة التالية:"
echo "   نفذ: git push -u origin main"
echo ""
echo "🚀 ثم اتبع الخطوات أعلاه للـ Deploy على Render!"
echo ""
